import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/abstract.dart';
import 'package:oviora/config/enums.dart';
import 'package:oviora/database/app_database.dart';

extension TimePeriodX on TimePeriod {
  DateTime? getStartDate() {
    final now = DateTime.now();
    switch (this) {
      case TimePeriod.last7Days:
        return now.subtract(const Duration(days: 7));
      case TimePeriod.last30Days:
        return now.subtract(const Duration(days: 30));
      case TimePeriod.last3Months:
        return now.subtract(const Duration(days: 90));
      case TimePeriod.allTime:
        return null; // No filter for all time
    }
  }
}

class InsightsRepo {
  final AppDatabase _database;

  InsightsRepo(this._database);

  Future<int> getLoggingStreak() async {
    // Get all daily logs ordered by date
    final logs = await (_database.select(
      _database.dailyLogDatabase,
    )..orderBy([(t) => OrderingTerm(expression: t.dateKey)])).get();

    if (logs.isEmpty) return 0;

    int streak = 1;

    // Iterate from the most recent log backwards
    for (int i = logs.length - 1; i >= 1; i--) {
      final currentDate = DateUtils.dateOnly(
        DateTime.tryParse(logs[i].dateKey) ?? DateTime.now(),
      );
      final previousDate = DateUtils.dateOnly(
        DateTime.tryParse(logs[i - 1].dateKey) ?? DateTime.now(),
      );

      final difference = currentDate.difference(previousDate).inDays;

      if (difference == 1) {
        streak++;
      } else {
        break; // Streak broken
      }
    }

    return streak;
  }

  Future<CycleInsights> getInsightsBy({required TimePeriod timePeriod}) async {
    final startDate = timePeriod.getStartDate();
    final startDateStr = startDate != null
        ? DateFormat('yyyy-MM-dd').format(startDate)
        : null;

    var query = _database.select(_database.cycleEvent)
      ..where((tbl) => tbl.eventType.isNotIn(['No bleeding']));

    // Add date filter if not all-time
    if (startDateStr != null) {
      query = query
        ..where((tbl) => tbl.date.isBiggerOrEqualValue(startDateStr));
    }

    final events =
        await (query..orderBy([(t) => OrderingTerm(expression: t.date)])).get();

    if (events.length < 2) {
      final loggingStreak = await getLoggingStreak();
      return CycleInsights(
        average: 0,
        longest: 0,
        shortest: 0,
        totalBleedingDays: 0,
        lastPeriod: null,
        loggingStreak: loggingStreak,
      );
    }
    final List<int> cycleLength = [];
    for (int i = 1; i < events.length; i++) {
      final currentDate = DateUtils.dateOnly(DateTime.parse(events[i].date));
      final previousDate = DateUtils.dateOnly(
        DateTime.parse(events[i - 1].date),
      );
      final difference = currentDate.difference(previousDate).inDays;
      cycleLength.add(difference);
    }
    if (cycleLength.isEmpty) {
      final loggingStreak = await getLoggingStreak();
      return CycleInsights(
        average: 0,
        longest: 0,
        shortest: 0,
        totalBleedingDays: 0,
        lastPeriod: null,
        loggingStreak: loggingStreak,
      );
    }
    final average =
        cycleLength.reduce((value, element) => value + element) ~/
        cycleLength.length;
    final longest = cycleLength.reduce((a, b) => a > b ? a : b);
    final shortest = cycleLength.reduce((a, b) => a < b ? a : b);
    final lastPeriod = DateUtils.dateOnly(DateTime.parse(events.last.date));
    final loggingStreak = await getLoggingStreak();

    return CycleInsights(
      average: average,
      longest: longest,
      shortest: shortest,
      totalBleedingDays: events.length,
      lastPeriod: lastPeriod,
      loggingStreak: loggingStreak,
    );
  }

  Future<Map<String, int>> getSymptomFrequency({
    required TimePeriod timePeriod,
  }) async {
    final startDate = timePeriod.getStartDate();
    final startDateStr = startDate != null
        ? DateFormat('yyyy-MM-dd').format(startDate)
        : null;

    var query = _database.select(_database.dailyLogDatabase);

    // Add date filter if not all-time
    if (startDateStr != null) {
      query = query
        ..where((tbl) => tbl.dateKey.isBiggerOrEqualValue(startDateStr));
    }

    final logs = await query.get();

    final Map<String, int> symptomCount = {};

    for (var log in logs) {
      if (log.symptoms != null && log.symptoms!.isNotEmpty) {
        final symptoms = List<String>.from(jsonDecode(log.symptoms!));
        for (var symptom in symptoms) {
          symptomCount[symptom] = (symptomCount[symptom] ?? 0) + 1;
        }
      }
    }

    return symptomCount;
  }

  Future<Map<String, double>> getSleepTrend({
    required TimePeriod timePeriod,
  }) async {
    final startDate = timePeriod.getStartDate();
    final startDateStr = startDate != null
        ? DateFormat('yyyy-MM-dd').format(startDate)
        : null;

    var query = _database.select(_database.dailyLogDatabase);

    // Add date filter if not all-time
    if (startDateStr != null) {
      query = query
        ..where((tbl) => tbl.dateKey.isBiggerOrEqualValue(startDateStr));
    }

    final logs =
        await (query..orderBy([(t) => OrderingTerm(expression: t.dateKey)]))
            .get();

    // Sleep index to hours mapping: [3h, 4h, 5h, 6h, 7h, 8h, 9h+]
    final sleepHoursList = [3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0];

    final Map<String, double> sleepData = {};

    for (var log in logs) {
      if (log.sleepTime != null && log.sleepTime! >= 0) {
        final date = DateTime.tryParse(log.dateKey);
        if (date != null) {
          final dateStr = DateFormat('EEE').format(date); // Mon, Tue, etc.
          final sleepHours = sleepHoursList[log.sleepTime!];
          sleepData[dateStr] = sleepHours;
        }
      }
    }

    return sleepData;
  }

  Future<List<CycleHistory>> getHistory({
    required TimePeriod timePeriod,
  }) async {
    final startDate = timePeriod.getStartDate();
    final startDateStr = startDate != null
        ? DateFormat('yyyy-MM-dd').format(startDate)
        : null;

    var query = await (_database.select(_database.cycleEvent)
      ..where((tbl) => tbl.eventType.isNotIn(['No bleeding'])));
    if (startDateStr != null) {
      query = query
        ..where((tbl) => tbl.date.isBiggerOrEqualValue(startDateStr));
    }

    //  final events = query..orderBy([(t) => OrderingTerm(expression: t.date)];

    final events =
        await (query..orderBy([(t) => OrderingTerm(expression: t.date)])).get();

    if (events.isEmpty) return [];

    final List<CycleHistory> history = [];
    DateTime? periodStart; // Earliest date in current bleeding period
    DateTime? periodEnd; // Most recent date in current bleeding period

    for (int i = 0; i < events.length; i++) {
      final currenDate = DateTime.parse(events[i].date);
      // periodEnd = DateTime.parse(events[i + 1].date);

      if (periodStart == null) {
        periodStart = currenDate;
        periodEnd = currenDate;
      } else {
        periodEnd = currenDate;
      }
      bool isGap = false;
      if (i + 1 < events.length) {
        final next = DateTime.parse(events[i + 1].date);
        isGap = next.difference(currenDate).inDays != 1;
      }
      if (isGap || i == events.length - 1) {
        history.add(
          CycleHistory(
            startDate: periodStart,
            endDate: periodEnd,
            duration: periodEnd.difference(periodStart).inDays + 1,
          ),
        );
        periodEnd = null;
        periodStart = null;
      }
    }

    return history;
  }
}

final insightsRepoProvider = Provider(
  (ref) => InsightsRepo(ref.read(appDatabaseProvider)),
);
