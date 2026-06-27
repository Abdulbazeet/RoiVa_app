import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/config/enums.dart';
import 'package:oviora/features/calendar/notifier/calendar_notifier.dart';
import 'package:oviora/features/dashboard/notifier/dashboard_notifier.dart';
import 'package:oviora/features/insights/notifier/insights_notifier.dart'
    hide insightsProvider;
import 'package:oviora/features/onboard/notifier/auth_controller.dart';
import 'package:oviora/features/track/repository/track_repo.dart';
import 'package:oviora/model/daily_log.dart';

class TrackNotifier extends AsyncNotifier<void> {
  late final TrackRepo _repository;
  @override
  FutureOr<void> build() {
    _repository = ref.watch(trackRepoProvider);
  }

  Future<void> saveTodayLog(DailyLog dailyLog) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.saveTodayLog(dailyLog);
    });
  }

  Future<void> saveTodayLogSilently(DailyLog dailyLog) async {
    await _repository.saveTodayLog(dailyLog);
  }

  Future<void> saveLog(DailyLog log) async {
    ('[TrackNotifier] saveLog: starting offline save');
    state = const AsyncLoading();
    try {
      await _repository.saveLog(log);
      state = const AsyncData(null);
      ('[TrackNotifier] saveLog: success');
      // Invalidate cycle insights to refresh with updated menstrual data
      ref.invalidate(insightsProvider);
      ref.invalidate(cycleHistoryProvider);
      ref.invalidate(emojiHIstoryProvider);
      ref.invalidate(daySymptomsProvider);
      ref.invalidate(healthMetricsProvider);
      ref.invalidate(dashboardNotifierProvider);
      ref.invalidate(mainInsights);
      ref.invalidate(sleepTrendProvider);
    } catch (error, stackTrace) {
      ('[TrackNotifier] saveLog: failed -> $error');
      (stackTrace);
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  Future<AsyncValue<DailyLog?>> getLog() async {
    state = const AsyncLoading();
    return await AsyncValue.guard(() async {
      return await _repository.getTodayLog();
    });
  }

  Future<DateTime?> getLastPeriod() {
    return _repository.getLastPeriod();
  }

  Future<bool> hasLoggedToday() {
    return _repository.hasLoggedToday();
  }

  Future<void> changeWeight(double newWeight) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.changeWeight(newWeight);
      ref.invalidate(profileProvider);
      ref.invalidate(healthMetricsProvider);
      ref.invalidate(dashboardNotifierProvider);
      ref.invalidate(mainInsights);
    });
  }
}

final trackNotifier = AsyncNotifierProvider<TrackNotifier, void>(
  TrackNotifier.new,
);
