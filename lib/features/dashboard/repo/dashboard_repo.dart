import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/enums.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/features/insights/repo/insights_repo.dart';
import 'package:oviora/model/dashboard_model.dart';

class DashboardRepo {
  final Ref ref;
  final AppDatabase _database;
  DashboardRepo(this._database, {required this.ref});
  Future<DashboardModel> fetchDashboardData() async {
    try {
      var query = (_database.select(_database.cycleEvent));
      var event = query..where((tbl) => tbl.eventType.isNotIn(['No bleeding']));
      final eventList =
          await (event..orderBy([
                (t) =>
                    OrderingTerm(expression: t.date, mode: OrderingMode.desc),
              ]))
              .get();
      final allEvent = eventList.isNotEmpty ? eventList.first : null;

      final lastEvent = DateUtils.dateOnly(
        DateTime.tryParse(allEvent?.date ?? DateTime.now().toString()) ??
            DateTime.now(),
      );
      final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
      var dayEvent = (_database.select(_database.dailyLogDatabase))
        ..where((tbl) => tbl.dateKey.equals(today));

      var dayLog = await dayEvent.getSingleOrNull();

      /// to get things like cycle - reuse eventList from above
      var events = eventList;

      final List<int> cycleLength = [];

      for (int i = 1; i < events.length; i++) {
        try {
          final currentDate = DateUtils.dateOnly(
            DateTime.parse(events[i].date),
          );
          final previousDate = DateUtils.dateOnly(
            DateTime.parse(events[i - 1].date),
          );
          final difference = previousDate.difference(currentDate).inDays;
          if (difference > 0) cycleLength.add(difference);
        } catch (e) {
          // Skip this cycle if date parsing fails
          continue;
        }
      }
      int? cycle = cycleLength.isNotEmpty ? cycleLength.last : null;
      final insights = await ref
          .read(insightsRepoProvider)
          .getInsightsBy(timePeriod: TimePeriod.allTime);

      final dashboardModel = DashboardModel(
        lastPeriod: lastEvent,
        waterIntake: dayLog?.waterGlass ?? 0,
        sleepTime: dayLog?.sleepTime,
        cycle: cycle ?? 28,
        averageCycle: insights.average > 0 ? insights.average : null,
        loggingStreak: insights.loggingStreak,
        currentDay: DateTime.now().difference(lastEvent).inDays + 1,
      );
      return dashboardModel;
    } catch (e, stackTrace) {
      rethrow;
    }
  }
}

final dashboardRepo = Provider<DashboardRepo>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return DashboardRepo(database, ref: ref);
});
