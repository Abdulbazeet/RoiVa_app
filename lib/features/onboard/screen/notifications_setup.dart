import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_design/material_design.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/onboard/notifier/notification_setup_controller.dart';
import 'package:oviora/model/user_model.dart';
import 'package:oviora/widgets/reminder_notifications_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class NotificationsSetup extends ConsumerStatefulWidget {
  const NotificationsSetup({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _NotificationsSetupState();
}

class _NotificationsSetupState extends ConsumerState<NotificationsSetup> {
  DateTime wakeTime = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    07,
    00,
  );

  DateTime? sleepTime = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    22,
    40,
  );
  final username = TextEditingController();
  String imageText = "";
  bool sleep = true;
  bool hydration = true;
  bool nutrition = true;
  bool movement = true;
  bool moodTracking = true;

  @override
  Widget build(BuildContext context) {
    final notificationSetUp = ref.watch(
      notificationSetupControllerNotifier.notifier,
    );
    final notificationSetUpState = ref.watch(
      notificationSetupControllerNotifier,
    );
    ref.listen(notificationSetupControllerNotifier, (previous, next) {
      next.whenOrNull(
        data: (data) {
          Utils.setSetupPage(3);
          context.go('/home');
        },
        error: (e, st) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving profile details: $e')),
          );
        },
      );
    });
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // ),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: .center,

                    children: [
                      SizedBox(height: 30),

                      Center(
                        child: SmoothPageIndicator(
                          controller: PageController(initialPage: 2),
                          count: Utils.carouselmages.length,
                          effect: ExpandingDotsEffect(
                            activeDotColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                            dotColor: Colors.grey.shade400,
                            dotHeight: 8,
                            dotWidth: 12,

                            expansionFactor: 3,
                          ),
                        ),
                      ),
                      SizedBox(height: 40),
                      Center(
                        child: Text(
                          'Choose Your Daily Support',
                          textAlign: .center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'Select the habits you\'d like reminders for.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      SizedBox(height: 20),
                      ReminderNotification(
                        isOn: sleep,
                        assets: 'assets/svgs/moon.svg',
                        title: 'Sleep Routine',
                        description: 'Optimize your circadian rhythm.',
                        hasChild: true,
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  showCupertinoModalPopup(
                                    context: context,
                                    builder: (context) {
                                      return ClipRRect(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(30),
                                          topRight: Radius.circular(30),
                                        ),

                                        child: Container(
                                          height: 300,
                                          color: CupertinoColors
                                              .systemBackground
                                              .resolveFrom(context),
                                          child: Column(
                                            mainAxisSize: .min,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 25,
                                                  vertical: 20,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      .spaceBetween,
                                                  //mainAxisSize: .min,
                                                  children: [
                                                    Text(
                                                      'Sleep time',
                                                      style: Theme.of(
                                                        context,
                                                      ).textTheme.headlineSmall,
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        setState(() {});
                                                        context.pop();
                                                      },
                                                      child: Text('Done'),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                height: 200,
                                                color: CupertinoColors
                                                    .systemBackground
                                                    .resolveFrom(context),
                                                child: CupertinoDatePicker(
                                                  mode: CupertinoDatePickerMode
                                                      .time,
                                                  use24hFormat: false,
                                                  initialDateTime: sleepTime,

                                                  onDateTimeChanged:
                                                      (DateTime newTime) {
                                                        sleepTime = newTime;
                                                      },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.surface.withValues(blue: .25),
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/svgs/night.svg',
                                        height: 14,
                                        width: 14,
                                        colorFilter: ColorFilter.mode(
                                          Theme.of(context).colorScheme.primary,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      RichText(
                                        textAlign: TextAlign.center,
                                        text: TextSpan(
                                          style: TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: DateFormat(
                                                'hh:mm',
                                              ).format(sleepTime!),
                                            ),
                                            TextSpan(text: '\n'),
                                            TextSpan(
                                              text: DateFormat(
                                                'a',
                                              ).format(sleepTime!),
                                              style: const TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  showCupertinoModalPopup(
                                    context: context,
                                    builder: (context) {
                                      return ClipRRect(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(30),
                                          topRight: Radius.circular(30),
                                        ),

                                        child: Container(
                                          height: 300,
                                          color: CupertinoColors
                                              .systemBackground
                                              .resolveFrom(context),
                                          child: Column(
                                            mainAxisSize: .min,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 25,
                                                  vertical: 20,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      .spaceBetween,
                                                  //mainAxisSize: .min,
                                                  children: [
                                                    Text(
                                                      'Wake time',
                                                      style: Theme.of(
                                                        context,
                                                      ).textTheme.headlineSmall,
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        setState(() {});
                                                        context.pop();
                                                      },
                                                      child: Text('Done'),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                height: 200,
                                                color: CupertinoColors
                                                    .systemBackground
                                                    .resolveFrom(context),
                                                child: CupertinoDatePicker(
                                                  mode: CupertinoDatePickerMode
                                                      .time,
                                                  use24hFormat: false,
                                                  initialDateTime: wakeTime,

                                                  onDateTimeChanged:
                                                      (DateTime newTime) {
                                                        wakeTime = newTime;
                                                      },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.surface.withValues(blue: .25),
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/svgs/sun.svg',
                                        height: 14,
                                        width: 14,
                                        colorFilter: ColorFilter.mode(
                                          Theme.of(context).colorScheme.primary,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      RichText(
                                        textAlign: TextAlign.center,
                                        text: TextSpan(
                                          style: TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: DateFormat(
                                                'hh:mm',
                                              ).format(wakeTime),
                                            ),
                                            TextSpan(text: '\n'),
                                            TextSpan(
                                              text: DateFormat(
                                                'a',
                                              ).format(wakeTime),
                                              style: const TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      ReminderNotification(
                        isOn: hydration,
                        assets: 'assets/svgs/water.svg',
                        title: 'Hydration Reminder',
                        description: 'Stay hydrated throughout the day.',
                      ),
                      SizedBox(height: 20),
                      ReminderNotification(
                        isOn: nutrition,
                        assets: 'assets/svgs/cutlery.svg',
                        title: 'Nutrition ',
                        description: 'Mindful eating and meal tracking.',
                      ),
                      SizedBox(height: 20),
                      ReminderNotification(
                        isOn: movement,
                        assets: 'assets/svgs/run.svg',
                        title: 'Movement',
                        description: 'Daily steps and exercise goals.',
                      ),
                      SizedBox(height: 20),
                      ReminderNotification(
                        isOn: moodTracking,
                        assets: 'assets/svgs/smile.svg',
                        title: 'Mood Tracking',
                        description: 'Check-ins for emotional balance.',
                      ),
                      SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () {
                          SleepRoutine sleepRoutine = SleepRoutine(
                            wakeTime: wakeTime,
                            sleepTime: sleepTime!,
                          );
                          NotificationSettings notificationSettings =
                              NotificationSettings(
                                hydrationReminder: hydration,
                                nutritionReminder: nutrition,
                                movementReminder: movement,
                                moodTrackingReminder: moodTracking,
                                sleepRoutine: sleepRoutine,
                              );
                          notificationSetUp.addNotificationSettings(
                            notificationSettings,
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Next'),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            NotificationSettings? notificationSettings;
                            notificationSetUp.addNotificationSettings(
                              notificationSettings,
                            );
                          },
                          child: Text(
                            'Skip for now',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface.withValues(alpha: .8),
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ),
            notificationSetUpState.isLoading
                ? Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .5),
                      ),
                      child: Center(
                        child: M3ELoadingIndicator(
                          containerColor: Colors.purple,
                        ),
                      ),
                    ),
                  )
                : Positioned.fill(child: SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
