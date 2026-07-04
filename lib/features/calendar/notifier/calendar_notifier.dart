import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/config/abstract.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/features/calendar/repository/calendar_repo.dart';
import 'package:oviora/model/cycle_prediction.dart';
import 'package:oviora/model/daily_log.dart';

class CalendarNotifier extends AsyncNotifier<void> {
  late CalendarRepo _cycleRepo;

  @override
  FutureOr<void> build() {
    _cycleRepo = ref.read(calendarRepoProvider);
  }

  Future<List<CycleEventData>> getEventsForMonth(DateTime month) async {
    return _cycleRepo.getEventsForMonth(month);
  }

  Future<CycleInsights> getInsights() async {
    return _cycleRepo.getInsights();
  }

  Future<CyclePrediction?> getCyclePrediction() async {
    return _cycleRepo.getCyclePrediction();
  }

  Future<List<EmojiInfo>> getEmojiHistory(DateTime date) async {
    return _cycleRepo.getEmojiHistory(date);
  }

  Future<List> getDaySymptoms(DateTime date) async {
    return _cycleRepo.getDaySymptoms(date);
  }

  Future<HealthMetrics> getHealthMetrics(DateTime date) async {
    return _cycleRepo.getHealthMetrics(date);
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

final cyclePredictionProvider = FutureProvider<CyclePrediction?>((ref) async {
  final notifier = ref.watch(calendarNotifier.notifier);
  return await notifier.getCyclePrediction();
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
