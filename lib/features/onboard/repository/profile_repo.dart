import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:oviora/model/user_model.dart';

class ProfileRepo {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;
  Future saveProfile(UserModel userProfile) async {
    final user = _auth.currentUser;
    if (user == null) {
      return;
    }
    var userInfo = _firestore.collection('users').doc(user.uid);
    // UserModel userModel = UserModel().copyWith(dob: dob, username: username, periodData: periodDate);
    await userInfo.set(
      userProfile.toMap(includeNulls: false),
      SetOptions(merge: true),
    );
    //  final String today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // final userDoc = _firestore
    //     .collection('users')
    //     .doc(user.uid)
    //     .collection('logs')
    //     .doc(today);
    // await userDoc.set(dailyLog.toMap(), SetOptions(merge: true));
  }
}

final profileRepoProvider = Provider<ProfileRepo>((ref) => ProfileRepo());
