import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/config/abstract.dart';
import 'package:oviora/config/enums.dart';
import 'package:oviora/features/insights/repo/insights_repo.dart';

class InsightsNotifier extends AsyncNotifier {
  late final InsightsRepo _repository;
  @override
  Future build() async {
    _repository = ref.watch(insightsRepoProvider);
  }

  Future<CycleInsights> refreshInsights(TimePeriod timePeriod) async {
    try {
      return await _repository.getInsightsBy(timePeriod: timePeriod);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, int>> getSymptomFrequency(TimePeriod timePeriod) async {
    try {
      return await _repository.getSymptomFrequency(timePeriod: timePeriod);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, double>> getSleepTrend(TimePeriod timePeriod) async {
    try {
      return await _repository.getSleepTrend(timePeriod: timePeriod);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<CycleHistory>> getCycleHistory({
    required TimePeriod timePeriod,
  }) async {
    try {
      final history = await _repository.getHistory(timePeriod: timePeriod);
      return history;
    } catch (error, stackTrace) {
      rethrow;
    }
  }
}

final insightsProvider = AsyncNotifierProvider<InsightsNotifier, void>(
  InsightsNotifier.new,
);

final mainInsights = FutureProvider.family<CycleInsights, TimePeriod>((
  ref,
  timePeriod,
) async {
  final notifier = ref.watch(insightsProvider.notifier);
  return await notifier.refreshInsights(timePeriod);
});

final symptomFrequencyProvider =
    FutureProvider.family<Map<String, int>, TimePeriod>((
      ref,
      timePeriod,
    ) async {
      final notifier = ref.watch(insightsProvider.notifier);
      return await notifier.getSymptomFrequency(timePeriod);
    });

final sleepTrendProvider =
    FutureProvider.family<Map<String, double>, TimePeriod>((
      ref,
      timePeriod,
    ) async {
      final notifier = ref.watch(insightsProvider.notifier);
      return await notifier.getSleepTrend(timePeriod);
    });

final cycleHistoryProvider =
    FutureProvider.family<List<CycleHistory>, TimePeriod>((
      ref,
      timePeriod,
    ) async {
      final notifier = ref.watch(insightsProvider.notifier);
      return await notifier.getCycleHistory(timePeriod: timePeriod);
    });
