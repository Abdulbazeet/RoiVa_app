import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/model/user_model.dart';

class NotificationSetupRepo {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;
  Future addNotificationSettings(NotificationSettings? settings) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) {
      return;
    }
    var currentDetails = _firestore.collection('users').doc(currentUser.uid);
    UserModel userModel = UserModel().copyWith(notificationSettings: settings);

    await currentDetails.update(userModel.toMap(includeNulls: false));
  }
}

final notificationSetupRepoProvider = Provider<NotificationSetupRepo>(
  (ref) => NotificationSetupRepo(),
);
