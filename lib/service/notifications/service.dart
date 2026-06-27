import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:oviora/config/utils.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   Future<void> initialize() async {
//     tz.initializeTimeZones();

//     try {
//       // 2. Get the TimezoneInfo object from your package
//       final timezoneInfo = await FlutterTimezone.getLocalTimezone();

//       // 3. Extract the String ID using the proper '.id' property
//       final String timeZoneName = timezoneInfo.identifier;

//       // 4. Map it to the timezone database location lookup
//       tz.setLocalLocation(tz.getLocation(timeZoneName));
//     } catch (_) {
//       // Safest fallback if the native platform bridge has any issues
//       tz.setLocalLocation(tz.getLocation('Africa/Lagos'));
//     }

//     const androidSettings = AndroidInitializationSettings(
//       '@mipmap/ic_launcher',
//     );

//     const settings = InitializationSettings(android: androidSettings);
//     final androidImplementation = flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >();
//     if (androidImplementation != null) {
//       await androidImplementation.requestNotificationsPermission();
//     }

//     await flutterLocalNotificationsPlugin.initialize(settings: settings);
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >()
//         ?.requestNotificationsPermission();
//   }

//   Future<void> scheduleDailyAffirmation({required TimeOfDay time}) async {
//     final affirmation =
//         Utils.affirmations[Random().nextInt(Utils.affirmations.length)];
//     final now = tz.TZDateTime.now(tz.local);

//     var scheduledDate = tz.TZDateTime(
//       tz.local,
//       now.year,
//       now.month,
//       now.day,
//       time.hour,
//       time.minute,
//     );
//     print("NOW: $now");
//     print("SCHEDULED: $scheduledDate");

//     if (scheduledDate.isBefore(now)) {
//       scheduledDate = scheduledDate.add(const Duration(days: 1));
//     }

//     await flutterLocalNotificationsPlugin.zonedSchedule(
//       scheduledDate: scheduledDate,

//       title: "💜 Daily Affirmation",
//       id: 1001,
//       body: affirmation,
//       payload: affirmation,
//       androidScheduleMode: AndroidScheduleMode.exact,
//       matchDateTimeComponents: DateTimeComponents.time,
//       notificationDetails: const NotificationDetails(
//         android: AndroidNotificationDetails(
//           "affirmations",
//           "Daily Affirmations",
//           importance: Importance.high,
//           priority: Priority.high,
//         ),
//       ),
//     );
//     final pending = await flutterLocalNotificationsPlugin
//         .pendingNotificationRequests();

//     print("Pending notifications: ${pending.length}");
//   }
// }
class NotificationService {
  static final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const settings = InitializationSettings(android: androidSettings);

    await plugin.initialize(settings: settings);
  }

  Future<void> scheduleDailyAffirmation({required TimeOfDay time}) async {}
}
