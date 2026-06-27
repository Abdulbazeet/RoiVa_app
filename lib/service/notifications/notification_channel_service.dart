import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:oviora/config/service.dart';
import 'package:oviora/service/notifications/notification_channel.dart';
import 'package:oviora/service/notifications/service.dart';

class NotificationChannelsService {
  static Future<void> createChannels() async {
    final implementation = NotificationService.plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (implementation == null) return;

    await implementation.createNotificationChannel(
      const AndroidNotificationChannel(
        NotificationChannels.affirmations,
        'Daily Affirmations',
        description: 'Daily motivation',
        importance: Importance.high,
      ),
    );

    await implementation.createNotificationChannel(
      const AndroidNotificationChannel(
        NotificationChannels.dailyLog,
        'Daily Log Reminders',
        description: 'Reminders to complete daily health logs',
        importance: Importance.high,
      ),
    );

    // await implementation.createNotificationChannel(
    //   const AndroidNotificationChannel(
    //     NotificationChannels.medications,
    //     'Medication Reminders',
    //     description: 'Medication notifications',
    //     importance: Importance.high,
    //   ),
    // );

    // await implementation.createNotificationChannel(
    //   const AndroidNotificationChannel(
    //     NotificationChannels.appointments,
    //     'Appointments',
    //     description: 'Appointment reminders',
    //     importance: Importance.high,
    //   ),
    // );
  }
}
