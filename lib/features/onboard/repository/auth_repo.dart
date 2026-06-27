import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepo {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;
  Stream<User?> get authChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;
  Future<void> _ensureUserProfile() async {
    final user = currentUser;
    if (user == null) {
      return;
    }
    final existingProfile = await _firestore
        .collection("users")
        .where('uid', isEqualTo: user.uid)
        .get();
    if (existingProfile.docs.isEmpty) {
      final userModel = UserModel(uid: user.uid, username: '', age: null);
      await _firestore.collection("users").doc(user.uid).set(userModel.toMap());
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // 1. Initialize GoogleSignIn with desired scopes
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );

      // 2. Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        // User canceled the sign-in
        return null;
      }

      // 3. Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // 4. Create a new credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 5. Sign in to Firebase with the credential
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      // 6. Ensure user profile exists in your database
      await _ensureUserProfile();
      await fetchLogFromFirebase();

      return userCredential;
    } catch (e) {
      // print("Google Sign-In Error: $e");
      rethrow;
    }
  }

  Future<void> saveQuestionnaireData(List<String> symptoms) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }
    final userDoc = _firestore.collection('users').doc(user.uid);
    UserModel? userModel;
    userModel!.copyWith(symptoms: symptoms);
    await userDoc.update({'symptoms': symptoms, 'periodData': {}});
  }

  Future<void> fetchLogFromFirebase() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    final database = AppDatabase();

    try {
      // 1) If local data already exists and latest row is synced, skip.
      final latestLocalLog =
          await (database.select(database.dailyLogDatabase)
                ..orderBy([(tbl) => OrderingTerm.desc(tbl.dateKey)])
                ..limit(1))
              .getSingleOrNull();

      if (latestLocalLog != null && latestLocalLog.isSynced) {
        return;
      }

      // 2) Fetch logs + events from Firebase.
      final logsSnapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('logs')
          .get();

      final eventsSnapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('events')
          .get();

      // 3) Write everything to local DB in one transaction.
      await database.transaction(() async {
        // Sync logs -> daily_log_database
        for (final doc in logsSnapshot.docs) {
          final data = doc.data();
          final dateKey = doc.id; // expected format: yyyy-MM-dd

          final waterGlass = (data['waterGlass'] as num?)?.toInt();
          final sleepTime = (data['sleepTime'] as num?)?.toInt();
          final weight = (data['weight'] as num?)?.toDouble();
          final menstralUpdate = (data['menstralUpdate'] as num?)?.toInt();

          final todayMillis = data['today'] as int?;
          final today = todayMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(todayMillis)
              : null;

          String? symptomsJson;
          final symptomsRaw = data['symptoms'];
          if (symptomsRaw is List) {
            symptomsJson = jsonEncode(
              symptomsRaw.map((e) => e.toString()).toList(),
            );
          }

          String? exerciseInfoJson;
          final exerciseRaw = data['exerciseInfo'];
          if (exerciseRaw is Map) {
            exerciseInfoJson = jsonEncode(
              Map<String, dynamic>.from(exerciseRaw),
            );
          } else if (exerciseRaw is String) {
            exerciseInfoJson = exerciseRaw;
          }

          String? emojiInfoJson;
          final emojiRaw = data['emojiInfo'];
          if (emojiRaw is List) {
            // Your local parser expects list of JSON strings
            final emojiAsJsonStrings = emojiRaw
                .whereType<Map>()
                .map((e) => jsonEncode(Map<String, dynamic>.from(e)))
                .toList();
            emojiInfoJson = jsonEncode(emojiAsJsonStrings);
          }

          final companion = DailyLogDatabaseCompanion.insert(
            userId: user.uid,
            dateKey: dateKey,
            waterGlass: Value(waterGlass),
            sleepTime: Value(sleepTime),
            weight: Value(weight),
            symptoms: Value(symptomsJson),
            menstralUpdate: Value(menstralUpdate),
            exerciseInfo: Value(exerciseInfoJson),
            emojiInfo: Value(emojiInfoJson),
            today: Value(today),
            isSynced: const Value(true),
          );

          await database
              .into(database.dailyLogDatabase)
              .insertOnConflictUpdate(companion);
        }

        // Sync events -> cycle_event
        for (final doc in eventsSnapshot.docs) {
          final data = doc.data();
          final date = doc.id; // expected format: yyyy-MM-dd

          final eventType = (data['eventType'] as String?) ?? 'No bleeding';

          final createdAtMillis = data['createdAt'] as int?;
          final updatedAtMillis = data['updatedAt'] as int?;

          final createdAt = createdAtMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(createdAtMillis)
              : DateTime.now();

          final updatedAt = updatedAtMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(updatedAtMillis)
              : DateTime.now();

          final eventCompanion = CycleEventCompanion.insert(
            eventType: eventType,
            date: date,
            createdAt: createdAt,
          userId: Value(user.uid),
            updatedAt: Value(updatedAt),
          );

          await database
              .into(database.cycleEvent)
              .insertOnConflictUpdate(eventCompanion);
        }
      });
    } catch (e) {
      rethrow;
    } finally {
      await database.close();
    }
  }
  Future<void> logout() async {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('page');
  }
}

final authRepoProvider = Provider<AuthRepo>((ref) => AuthRepo());
