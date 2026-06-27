import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:oviora/service/notifications/notification_channel.dart';

class NotificationDetailsFactory {
  static NotificationDetails affirmation() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.affirmations,
        'Daily Affirmations',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
  }

  static NotificationDetails dailyLog() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.dailyLog,
        'Daily Log Reminders',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
  }
static NotificationDetails waterLog() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.waterLog,
        'Water Log Reminders',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
  }

}
