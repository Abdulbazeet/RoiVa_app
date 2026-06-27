import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'package:oviora/config/utils.dart';
import 'package:oviora/service/constants/notification_constants.dart';
import 'package:oviora/service/notifications/notification_details_factory.dart';
import 'package:oviora/service/notifications/service.dart';

class NotificationScheduler {
  static Future<void> scheduleAffirmation(TimeOfDay time) async {
    final affirmation =
        Utils.affirmations[Random().nextInt(Utils.affirmations.length)];

    final scheduledDate = _nextOccurrence(time);

    await NotificationService.plugin.zonedSchedule(
      body: affirmation,
      title: '💜 Daily Affirmation',
      id: NotificationConstants.affirmations,
      payload: affirmation,

      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      scheduledDate: scheduledDate,
      notificationDetails: NotificationDetailsFactory.affirmation(),
    );
    final pending = await NotificationService.plugin
        .pendingNotificationRequests();

    print("Pending notifications: ${pending.length}");

    for (final notification in pending) {
      print("ID: ${notification.id}");
      print("Title: ${notification.title}");
    }
  }

  static tz.TZDateTime _nextOccurrence(TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);

    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    return scheduledDate;
  }

  static Future<void> scheduleDailyLogReminder(TimeOfDay time) async {
    await NotificationService.plugin.zonedSchedule(
      id: NotificationConstants.dailyLOg,
      title: 'Daily check-in',
      body: 'You have not logged your health update today.',
      payload: 'daily_log',
      scheduledDate: _nextOccurrence(time),
      notificationDetails: NotificationDetailsFactory.dailyLog(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
  static Future<void> scheduleDailyWaterReminder(TimeOfDay time) async {
    await NotificationService.plugin.zonedSchedule(
      id: NotificationConstants.waterLog,
      title: 'Daily water reminder',
      body: 'Don\'t forget to drink a cup of water today!',
      payload: 'daily_water',
      scheduledDate: _nextOccurrence(time),
      notificationDetails: NotificationDetailsFactory.waterLog(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> cancelDailyLogReminder() async {
    await NotificationService.plugin.cancel(id: NotificationConstants.dailyLOg);
  }

  static Future<void> scheduleTomorrowDailyLogReminder(TimeOfDay time) async {
    final tomorrow = _nextOccurrence(time).add(const Duration(days: 1));

    await NotificationService.plugin.zonedSchedule(
      id: NotificationConstants.dailyLOg,
      title: 'Daily check-in',
      body: 'You have not logged your health update today.',
      payload: 'daily_log',
      scheduledDate: tomorrow,
      notificationDetails: NotificationDetailsFactory.dailyLog(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
