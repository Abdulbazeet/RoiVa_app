import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:oviora/config/service.dart';
import 'package:oviora/service/notifications/service.dart';

class NotificationPermissions {
  static Future<void> request() async {
    final implementation = NotificationService.plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await implementation?.requestNotificationsPermission();
    await implementation?.requestExactAlarmsPermission();
  }
}
