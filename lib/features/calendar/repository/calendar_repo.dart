import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/abstract.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/model/cycle_prediction.dart';
import 'package:oviora/model/daily_log.dart';

class CalendarRepo {
  CalendarRepo(this._database);

  final AppDatabase _database;

  Future<List<CycleEventData>> getEventsForMonth(DateTime month) async {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 0);
    final startDate = DateFormat('yyyy-MM-dd').format(start);
    final endDate = DateFormat('yyyy-MM-dd').format(end);

    var data = await (_database.select(
      _database.cycleEvent,
    )..where((tbl) => tbl.date.isBetweenValues(startDate, endDate))).get();

    return data;
  }

  Future<CycleInsights> getInsights() async {
    final events =
        await (_database.select(_database.cycleEvent)
              ..where((tbl) => tbl.eventType.isNotIn(['No bleeding']))
              ..orderBy([(t) => OrderingTerm(expression: t.date)]))
            .get();
    // for (var event in events) {
    //   print('Event: ${event.date} - ${event.eventType}');
    // }
    if (events.length < 2) {
      return CycleInsights(
        average: 0,
        longest: 0,
        shortest: 0,
        totalBleedingDays: 0,
        lastPeriod: null,
        loggingStreak: 0,
      );
    }
    final periodStarts = CyclePrediction.periodStartsFromBleedingDates(
      events.map((event) => DateTime.parse(event.date)).toList(),
    );
    if (periodStarts.length < 2) {
      return CycleInsights(
        average: 0,
        longest: 0,
        shortest: 0,
        totalBleedingDays: events.length,
        lastPeriod: DateUtils.dateOnly(DateTime.parse(events.last.date)),
        loggingStreak: 0,
      );
    }

    final List<int> cycleLength = [];
    for (int i = 1; i < periodStarts.length; i++) {
      cycleLength.add(periodStarts[i].difference(periodStarts[i - 1]).inDays);
    }
    final average =
        cycleLength.reduce((value, element) => value + element) ~/
        cycleLength.length;
    final longest = cycleLength.reduce((a, b) => a > b ? a : b);
    final shortest = cycleLength.reduce((a, b) => a < b ? a : b);
    final lastPeriod = DateUtils.dateOnly(DateTime.parse(events.last.date));

    return CycleInsights(
      average: average,
      longest: longest,
      shortest: shortest,
      totalBleedingDays:
          events.length, // All fetched events are bleeding-related
      lastPeriod: lastPeriod,
      loggingStreak: 0,
    );
  }

  Future<CyclePrediction?> getCyclePrediction() async {
    final events =
        await (_database.select(_database.cycleEvent)
              ..where((tbl) => tbl.eventType.isNotIn(['No bleeding']))
              ..orderBy([(t) => OrderingTerm(expression: t.date)]))
            .get();

    return CyclePrediction.fromBleedingDates(
      events.map((event) => DateTime.parse(event.date)).toList(),
    );
  }

  Future<List<EmojiInfo>> getEmojiHistory(DateTime date) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);

    final result = await (_database.select(
      _database.dailyLogDatabase,
    )..where((tbl) => tbl.dateKey.equals(dateStr))).getSingleOrNull();

    if (result == null ||
        result.emojiInfo == null ||
        result.emojiInfo!.isEmpty) {
      return [];
    }
    try {
      final List<dynamic> decodedList = jsonDecode(result.emojiInfo!);
      return decodedList
          .map((item) => EmojiInfo.fromJson(item as String))
          .toList();
    } catch (e) {
      debugPrint('Error decoding emoji history: $e');
      return [];
    }
  }

  Future<List> getDaySymptoms(DateTime date) async {
    var query = (_database.select(_database.dailyLogDatabase));
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    query = query..where((tbl) => tbl.dateKey.equals(dateStr));
    final result =
        await (query..orderBy([(t) => OrderingTerm(expression: t.symptoms)]))
            .getSingleOrNull();
    if (result == null || result.symptoms == null || result.symptoms!.isEmpty) {
      return [];
    } else {
      return jsonDecode(result.symptoms!);
    }
    //.getSingleOrNull();
  }

  Future<HealthMetrics> getHealthMetrics(DateTime date) async {
    var query = (_database.select(_database.dailyLogDatabase));
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    query = query..where((tbl) => tbl.dateKey.equals(dateStr));
    final result =
        await (query..orderBy([(t) => OrderingTerm(expression: t.weight)]))
            .getSingleOrNull();
    if (result == null) {
      return HealthMetrics(weight: 0.0, glassOfWater: 0);
    } else {
      final weight = result.weight ?? 0.0;
      final glassOfWater = result.waterGlass ?? 0;
      return HealthMetrics(weight: weight, glassOfWater: glassOfWater);
    }
  }

  Future<ExerciseInfo> getExerciseMetrics(DateTime date) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final result = await (_database.select(
      _database.dailyLogDatabase,
    )..where((tbl) => tbl.dateKey.equals(dateStr))).getSingleOrNull();
    final exerciseInfo = result?.exerciseInfo;

    if (exerciseInfo == null || exerciseInfo.isEmpty) {
      return ExerciseInfo(exercise: []);
    }

    return ExerciseInfo.fromJson(exerciseInfo);
  }

  Future<MealModel> getMeal(DateTime date) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final result = await (_database.select(
      _database.dailyLogDatabase,
    )..where((tbl) => tbl.dateKey.equals(dateStr))).getSingleOrNull();
    final mealInfo = result?.mealModel;

    if (mealInfo == null || mealInfo.isEmpty) {
      return MealModel();
    }

    return MealModel.fromJson(mealInfo);
  }

  //for insightss

  // for history of cylee
}

final calendarRepoProvider = Provider(
  (ref) => CalendarRepo(ref.read(appDatabaseProvider)),
);
