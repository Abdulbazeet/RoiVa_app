import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oviora/features/dashboard/screen/dashboard.dart';
import 'package:oviora/features/calendar/screen/calendar.dart';
import 'package:oviora/features/insights/screen/insights.dart';
import 'package:oviora/features/learn/screen/learn.dart';
import 'package:oviora/features/track/repository/track_repo.dart';
import 'package:oviora/features/track/screen/track.dart';
import 'package:oviora/features/home/notifier/home_notifier.dart';
import 'package:oviora/service/notifications/notification_scheduler.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  void selected(int index) {
    ref.read(selectedIndexProvider.notifier).selectTab(index);
  }

  bool isSelected(int index) => ref.watch(selectedIndexProvider) == index;

  final List<Widget> _body = const [
    DashBoard(),
    Track(),
    Calendar(),
    Insights(),
    Learn(),
  ];

  Future<void> _initializeNotifications() async {
    final track = ref.read(trackRepoProvider);
    await NotificationScheduler.scheduleAffirmation(
      TimeOfDay(hour: 08, minute: 00),
    );
    if (!await track.hasLoggedToday()) {
      await NotificationScheduler.scheduleDailyLogReminder(
        TimeOfDay(hour: 20, minute: 00),
      );
    }

    await NotificationScheduler.scheduleDailyWaterReminder(
      TimeOfDay(hour: 10, minute: 00),
    );
    await NotificationScheduler.scheduleDailyWaterReminder(
      TimeOfDay(hour: 13, minute: 00),
    );

    await NotificationScheduler.scheduleDailyWaterReminder(
      TimeOfDay(hour: 15, minute: 00),
    );
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await _initializeNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedIndexProvider);
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: SafeArea(bottom: false, child: _body[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        height: 60,

        onDestinationSelected: (index) {
          selected(index);
        },
        selectedIndex: selectedIndex,
        indicatorColor: Colors.transparent,
        labelPadding: EdgeInsets.zero,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        backgroundColor: Theme.of(
          context,
        ).colorScheme.surface.withValues(blue: .25),
        elevation: 1,

        destinations: [
          NavigationDestination(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/home-outlined.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Home',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            selectedIcon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/home.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Home',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            label: '',
          ),
          NavigationDestination(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/note_outlined.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Track',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            selectedIcon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/note.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Track',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            label: '',
          ),
          NavigationDestination(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/calendar-outlined.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Calendar',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            selectedIcon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/calendar.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Calendar',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            label: '',
          ),
          NavigationDestination(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/chart-outlined.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Insights',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            selectedIcon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/chart.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Insights',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            label: '',
          ),
          NavigationDestination(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/brain-outlined.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Learn',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            selectedIcon: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: .center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/brain.svg',
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Learn',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
