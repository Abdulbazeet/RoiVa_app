import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:oviora/model/event.dart';
import 'package:oviora/model/user_model.dart';
import 'package:oviora/service/notifications/notification_scheduler.dart';

class TrackRepo {
  TrackRepo(this._database);

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;
  final AppDatabase _database;

  Future<void> saveTodayLog(DailyLog dailyLog) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }
    final String today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final userDoc = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('logs')
        .doc(today);
    await userDoc.set(dailyLog.toMap(), SetOptions(merge: true));

    if (dailyLog.weight != null && dailyLog.weight! > 0) {
      await _firestore.collection('users').doc(user.uid).set({
        'weight': dailyLog.weight,
      }, SetOptions(merge: true));
    }

    // to update the last period event if there is a menstral update
    var query = (_database.select(_database.cycleEvent));
    var event = query..where((tbl) => tbl.eventType.isNotIn(['No bleeding']));
    final eventList =
        await (event..orderBy([
              (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            ]))
            .get();
    final lastEvent = eventList.isEmpty
        ? null
        : DateTime.tryParse(eventList.first.date);

    final periodChange = _firestore.collection('users').doc(user.uid);
    final menstrualUpdate = dailyLog.menstralUpdate;
    final isBleeding =
        menstrualUpdate != null && menstrualUpdate >= 0 && menstrualUpdate < 4;
    if (lastEvent != null && isBleeding) {
      await periodChange.set(
        PeriodData(lastPeriodDate: DateUtils.dateOnly(lastEvent)).toMap(),
        SetOptions(merge: true),
      );
    }

    // to save event too

    await saveEvent(
      dailyLog.menstralUpdate != null
          ? Utils.cyclePhases[dailyLog.menstralUpdate!]
          : Utils.cyclePhases[4],
      dailyLog.today ?? DateTime.now(),
    );
  }

  Future<void> saveEvent(String eventType, DateTime createdAt) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }
    Event event = Event(
      eventType: eventType,
      date: DateTime.now(),
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
    final String today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final userDoc = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('events')
        .doc(today);
    await userDoc.set(event.toMap(), SetOptions(merge: true));
  }

  //offline log saving

  Future<void> saveLog(DailyLog log) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final savedLog = DailyLogDatabaseCompanion.insert(
      dateKey: today,
      userId: user.uid,
      waterGlass: Value(log.waterGlass),
      sleepTime: Value(log.sleepTime),
      weight: Value(log.weight),
      today: Value(log.today),
      symptoms: Value(log.symptoms != null ? jsonEncode(log.symptoms) : null),
      isSynced: Value(false),
      emojiInfo: Value(
        log.emojiInfo != null
            ? jsonEncode(log.emojiInfo!.map((e) => e.toJson()).toList())
            : null,
      ),
      //  lastPeriod: Value(log.menstralUpdate != 4 ? log.today : null),
      menstralUpdate: Value(log.menstralUpdate),
      exerciseInfo: Value(log.exerciseInfo?.toJson()),
      mealModel: Value(
        log.mealModel != null ? jsonEncode(log.mealModel!.toMap()) : null,
      ),
    );
    await _database
        .into(_database.dailyLogDatabase)
        .insertOnConflictUpdate(savedLog);

    if (log.menstralUpdate != null) {
      final savedCycleEvent = CycleEventCompanion.insert(
        eventType: Utils.cyclePhases[log.menstralUpdate!],
        date: today,
        userId: Value(user.uid),
        createdAt: log.today ?? DateTime.now(),
        updatedAt: Value(DateTime.now()),
      );
      await _database
          .into(_database.cycleEvent)
          .insertOnConflictUpdate(savedCycleEvent);
    }
    await NotificationScheduler.cancelDailyLogReminder();
    await NotificationScheduler.scheduleTomorrowDailyLogReminder(
      TimeOfDay(hour: 20, minute: 00),
    );
  }

  Future<DateTime?> getLastPeriod() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    final query = _database.select(_database.dailyLogDatabase)
      ..where(
        (tbl) =>
            tbl.userId.equals(user.uid) &
            tbl.menstralUpdate.isIn(const [0, 1, 2, 3]),
      )
      ..orderBy([
        (tbl) => OrderingTerm(expression: tbl.dateKey, mode: OrderingMode.desc),
      ])
      ..limit(1);

    final row = await query.getSingleOrNull();
    return row == null ? null : DateTime.tryParse(row.dateKey);
  }

  //offline log retrieval
  Future<DailyLog?> getTodayLog() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final row =
        await (_database.select(_database.dailyLogDatabase)..where(
              (tbl) =>
                  tbl.userId.equals(user.uid) & tbl.dateKey.equals(todayStr),
            ))
            .getSingleOrNull();

    if (row == null) {
      return null;
    }

    return DailyLog(
      mealModel: row.mealModel != null
          ? MealModel.fromMap(jsonDecode(row.mealModel!))
          : null,

      menstralUpdate: row.menstralUpdate,
      sleepTime: row.sleepTime,
      weight: row.weight,
      today: DateTime.tryParse(row.today.toString()),
      waterGlass: row.waterGlass,
      symptoms: row.symptoms != null
          ? List<String>.from(jsonDecode(row.symptoms!))
          : null,
      emojiInfo: row.emojiInfo != null
          ? List<EmojiInfo>.from(
              jsonDecode(row.emojiInfo!).map((e) => EmojiInfo.fromJson(e)),
            )
          : null,
      exerciseInfo: row.exerciseInfo != null
          ? ExerciseInfo.fromJson(row.exerciseInfo!)
          : null,
    );
  }

  Future<bool> hasLoggedToday() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final row =
        await (_database.select(_database.dailyLogDatabase)..where(
              (tbl) => tbl.userId.equals(user.uid) & tbl.dateKey.equals(today),
            ))
            .getSingleOrNull();

    return row != null;
  }

  Future<void> changeWeight(double newWeight) async {
    if (newWeight <= 0) {
      throw Exception('Weight must be greater than zero');
    }

    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final now = DateTime.now();
    final existingLog =
        await (_database.select(_database.dailyLogDatabase)..where(
              (tbl) =>
                  tbl.userId.equals(user.uid) & tbl.dateKey.equals(todayStr),
            ))
            .getSingleOrNull();

    if (existingLog != null) {
      final updatedLog = existingLog.copyWith(
        weight: Value(newWeight),
        today: Value(existingLog.today ?? now),
        isSynced: false,
      );
      await _database
          .into(_database.dailyLogDatabase)
          .insertOnConflictUpdate(updatedLog);
    } else {
      final newLog = DailyLogDatabaseCompanion.insert(
        userId: user.uid,
        dateKey: todayStr,
        weight: Value(newWeight),
        today: Value(now),
        isSynced: const Value(false),
      );
      await _database
          .into(_database.dailyLogDatabase)
          .insertOnConflictUpdate(newLog);
    }

    final userDoc = _firestore.collection('users').doc(user.uid);
    final logDoc = userDoc.collection('logs').doc(todayStr);
    final batch = _firestore.batch();

    batch.set(userDoc, {'weight': newWeight}, SetOptions(merge: true));
    batch.set(logDoc, {
      'weight': newWeight,
      'today': now.millisecondsSinceEpoch,
    }, SetOptions(merge: true));

    try {
      await batch.commit();
      await (_database.update(_database.dailyLogDatabase)..where(
            (tbl) => tbl.userId.equals(user.uid) & tbl.dateKey.equals(todayStr),
          ))
          .write(const DailyLogDatabaseCompanion(isSynced: Value(true)));
    } catch (e) {
      debugPrint('Failed to sync weight update: $e');
    }
  }
}

final trackRepoProvider = Provider<TrackRepo>(
  (ref) => TrackRepo(ref.read(appDatabaseProvider)),
);
