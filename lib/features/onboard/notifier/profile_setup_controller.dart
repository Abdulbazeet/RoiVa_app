import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/features/onboard/repository/profile_repo.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:oviora/model/user_model.dart';

class ProfileSetupController extends AsyncNotifier {
  late ProfileRepo _repo;
  @override
  FutureOr<dynamic> build() {
    _repo = ref.watch(profileRepoProvider);
  }

  Future saveProfile(UserModel userProfile) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repo.saveProfile(userProfile);
    });
  }
}

final profileSetupControlerNotifier =
    AsyncNotifierProvider<ProfileSetupController, void>(
      ProfileSetupController.new,
    );
