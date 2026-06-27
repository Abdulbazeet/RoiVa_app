import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/model/user_model.dart';
import 'package:oviora/features/onboard/repository/notification_setup_repo.dart';

class NotificationSetupController extends AsyncNotifier {
  late final NotificationSetupRepo _repo;
  @override
  FutureOr<dynamic> build() {
    _repo = ref.watch(notificationSetupRepoProvider);
  }

  Future addNotificationSettings(NotificationSettings? settings) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repo.addNotificationSettings(settings);
    });
  }
}

final notificationSetupControllerNotifier =
    AsyncNotifierProvider<NotificationSetupController, void>(
      NotificationSetupController.new,
    );
