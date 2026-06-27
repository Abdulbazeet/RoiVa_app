import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/dashboard/notifier/dashboard_notifier.dart';
import 'package:oviora/features/dashboard/widget/dashboard_cycle.dart';
import 'package:oviora/features/dashboard/widget/dashboard_metrics.dart';
import 'package:oviora/model/user_model.dart';
import 'package:oviora/features/onboard/notifier/auth_controller.dart';

class DashBoard extends ConsumerStatefulWidget {
  const DashBoard({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DashBoardState();
}

class _DashBoardState extends ConsumerState<DashBoard> {
  String _safeUsername(UserModel? userModel) {
    final name = userModel?.username?.trim();
    if (name == null || name.isEmpty) {
      return 'there';
    }
    return name;
  }

  String _initialFromName(String name) {
    if (name == 'there' || name.isEmpty) {
      return 'O';
    }
    return name[0].toUpperCase();
  }

  String randomWords() {
    Random rm = Random();
    var index = rm.nextInt(50);
    return Utils.affirmations[index];
  }

  String affirmation = '';

  @override
  void initState() {
    super.initState();
    affirmation = randomWords();
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);
    String greeting() {
      final h = DateTime.now().hour;
      return h < 12
          ? "Good morning"
          : h < 17
          ? "Good afternoon"
          : "Good evening";
    }

    final userModel = profile.value;
    final username = _safeUsername(userModel);
    final initial = _initialFromName(username);
    final dashboard = ref.watch(dashboardNotifierProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        initial,
                        style: Theme.of(
                          context,
                        ).textTheme.headlineSmall?.copyWith(fontWeight: .bold),
                      ),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: .start,
                      mainAxisSize: .min,
                      children: [
                        Text(
                          "${greeting()}, $username",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(fontWeight: .bold),
                        ),
                        Text(
                          DateFormat('EEEE, MMM d').format(DateTime.now()),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: .w400, fontSize: 12),
                        ),
                      ],
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        context.push('/settings');
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.surface.withValues(blue: .25),
                          shape: .circle,
                        ),
                        child: Icon(Icons.settings),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Container(
                  // height: 90,
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color:
                        //  Theme.of(context).colorScheme.primary,
                        Theme.of(
                          context,
                        ).colorScheme.surface.withValues(blue: .25),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "TODAY'S AFFIRMATION",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: .bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "\"$affirmation\"",
                        // textAlign: .center,
                        style: Theme.of(
                          context,
                        ).textTheme.headlineSmall?.copyWith(fontStyle: .italic),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                dashboard.when(
                  data: (data) => dashboardCycle(
                    loggingStreak: data.loggingStreak,
                    averageCycle: data.averageCycle,
                    context: context,
                    cycleDay: data.currentDay,
                    cycleLength: data.cycle,
                    lastPeriodDate: data.lastPeriod,
                  ),
                  error: (e, s) => Text(
                    "Error loading dashboard data",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                  ),
                  loading: () => dashboardCycle(
                    loggingStreak: null,
                    context: context,
                    cycleDay: null,
                    cycleLength: null,
                    lastPeriodDate: null,
                    averageCycle: null,
                  ),
                ),

                SizedBox(height: 20),
                dashboard.when(
                  data: (data) => dashboardMetrics(
                    context: context,
                    waterIntake: data.waterIntake,
                    sleepHours: data.sleepTime,
                  ),
                  error: (e, s) => Text(
                    "Error loading cycle history",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                  ),
                  loading: () => dashboardMetrics(
                    context: context,
                    waterIntake: null,
                    sleepHours: null,
                  ),
                ),
                // ElevatedButton(
                //   onPressed: () async {

                //     // await NotificationService().scheduleDailyAffirmation(
                //     //   time: TimeOfDay(hour: 13, minute: 05),
                //     // );
                //     final now = TimeOfDay.now();

                //     await NotificationScheduler.scheduleAffirmation(
                //       TimeOfDay(hour: 16, minute: 34),
                //     );
                //     // final now = DateTime.now();

                //     // await NotificationScheduler.scheduleAffirmation(
                //     //   TimeOfDay(hour: now.hour, minute: now.minute + 1),
                //     // );
                //   },
                //   child: const Text('Test Notification'),
                // ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
