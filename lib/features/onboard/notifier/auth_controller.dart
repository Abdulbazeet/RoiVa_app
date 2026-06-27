import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/model/user_model.dart';
import 'package:oviora/features/onboard/repository/auth_repo.dart';

class AuthNotifier extends AsyncNotifier<User?> {
  late final AuthRepo _authRepo;
  @override
  FutureOr<User?> build() {
    _authRepo = ref.watch(authRepoProvider);
    _authRepo.authChanges.listen((user) {
      state = AsyncData(user);
    });
    return _authRepo.currentUser;
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _authRepo.signInWithGoogle();
      return _authRepo.currentUser;
    });
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _authRepo.logout();
      return null;
    });
  }
}

final authNotifierProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  () => AuthNotifier(),
);

final authStateProvider = StreamProvider<User?>((ref) {
  final authRepo = ref.watch(authRepoProvider);
  return authRepo.authChanges;
});

final profileProvider = StreamProvider<UserModel?>((ref) {
  final user = ref.watch(authStateProvider).value;
  if (user == null) {
    return Stream.empty();
  }
  return FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .snapshots()
      .map((doc) {
        if (!doc.exists) {
          print('2');
          return null;
        }
        // return UserModel.fromMap({...doc.data()!, 'uid': user.uid});
        return UserModel.fromMap(doc.data()!);
      });
});
