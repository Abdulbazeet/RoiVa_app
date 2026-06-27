import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/features/dashboard/repo/dashboard_repo.dart';
import 'package:oviora/model/dashboard_model.dart';

class DashboardNotifier extends AsyncNotifier<DashboardModel> {
  late DashboardRepo _dashboardRepo;
  @override
  FutureOr<DashboardModel> build() async {
    _dashboardRepo = ref.read(dashboardRepo);
    return await _dashboardRepo.fetchDashboardData();
  }

  Future<void> refreshDashboard() async {
    state = const AsyncValue.loading();
    try {
      final dashboardData = await _dashboardRepo.fetchDashboardData();
      state = AsyncValue.data(dashboardData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final dashboardNotifierProvider =
    AsyncNotifierProvider<DashboardNotifier, DashboardModel>(
      () => DashboardNotifier(),
    );

/// Derived providers for individual dashboard data
final dashboardCycleProvider = FutureProvider<int>((ref) async {
  final dashboard = await ref.watch(dashboardNotifierProvider.future);
  return dashboard.cycle;
});

final dashboardWaterIntakeProvider = FutureProvider<int?>((ref) async {
  final dashboard = await ref.watch(dashboardNotifierProvider.future);
  return dashboard.waterIntake;
});

final dashboardSleepTimeProvider = FutureProvider<int?>((ref) async {
  final dashboard = await ref.watch(dashboardNotifierProvider.future);
  return dashboard.sleepTime;
});

final dashboardLastPeriodProvider = FutureProvider<DateTime?>((ref) async {
  final dashboard = await ref.watch(dashboardNotifierProvider.future);
  return dashboard.lastPeriod;
});

final dashboardCurrentDayProvider = FutureProvider<int>((ref) async {
  final dashboard = await ref.watch(dashboardNotifierProvider.future);
  return dashboard.currentDay;
});
