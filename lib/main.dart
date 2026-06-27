import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/config/routes.dart';
import 'package:oviora/service/notifications/notification_channel_service.dart';
import 'package:oviora/service/notifications/notification_permissions.dart';
import 'package:oviora/service/notifications/service.dart';
import 'package:oviora/config/theme.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/firebase_options.dart';
import 'package:oviora/service/notifications/timezone_service.dart';

// import 'package:timezone/data/latest_all.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Utils.init();

  // tz.initializeTimeZones();
await TimezoneService.initialize();

  await NotificationService.initialize();

  await NotificationPermissions.request();

  await NotificationChannelsService.createChannels();

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: OvioraTheme.dark(),
      routerConfig: AppRoutes.goRoute,
    );
  }
}
