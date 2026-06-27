import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/config/abstract.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/features/calendar/repository/calendar_repo.dart';
import 'package:oviora/model/daily_log.dart';

class CalendarNotifier extends AsyncNotifier<void> {
  late CalendarRepo _cycleRepo;

  @override
  FutureOr<void> build() {
    _cycleRepo = ref.read(calendarRepoProvider);
  }

  Future<List<CycleEventData>> getEventsForMonth(DateTime month) async {
    try {
      final events = await _cycleRepo.getEventsForMonth(month);
      return events;
    } catch (error, stackTrace) {
      rethrow;
    }
  }

  Future<CycleInsights> getInsights() async {
    try {
      final length = await _cycleRepo.getInsights();
      return length;
    } catch (error, stackTrace) {
      rethrow;
    }
  }

  Future<List<EmojiInfo>> getEmojiHistory(DateTime date) async {
    try {
      final emojiHistory = await _cycleRepo.getEmojiHistory(date);
      return emojiHistory;
    } catch (error, stackTrace) {
      rethrow;
    }
  }

  Future<List> getDaySymptoms(DateTime date) async {
    try {
      final symptoms = await _cycleRepo.getDaySymptoms(date);
      return symptoms;
    } catch (error, stackTrace) {
      rethrow;
    }
  }

  Future<HealthMetrics> getHealthMetrics(DateTime date) async {
    try {
      final metrics = await _cycleRepo.getHealthMetrics(date);
      return metrics;
    } catch (error, stackTrace) {
      rethrow;
    }
  }

  Future<MealModel> getMeal(DateTime date) async {
    return _cycleRepo.getMeal(date);
  }

  Future<ExerciseInfo> getExerciseMetrics(DateTime date) async {
    return _cycleRepo.getExerciseMetrics(date);
  }
}

final calendarNotifier = AsyncNotifierProvider<CalendarNotifier, void>(
  CalendarNotifier.new,
);

// to return insighs,
final insightsProvider = FutureProvider<CycleInsights>((ref) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getInsights();
});

// to return cycle history,

//for emoji history
final emojiHIstoryProvider = FutureProvider.family<List<EmojiInfo>, DateTime>((
  ref,
  date,
) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getEmojiHistory(date);
});

final daySymptomsProvider = FutureProvider.family<List, DateTime>((
  ref,
  date,
) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getDaySymptoms(date);
});

final healthMetricsProvider = FutureProvider.family<HealthMetrics, DateTime>((
  ref,
  date,
) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getHealthMetrics(date);
});

final exerciseMetricsProvider = FutureProvider.family<ExerciseInfo, DateTime>((
  ref,
  date,
) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getExerciseMetrics(date);
});

final mealProvider = FutureProvider.family<MealModel, DateTime>((
  ref,
  date,
) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getMeal(date);
});
