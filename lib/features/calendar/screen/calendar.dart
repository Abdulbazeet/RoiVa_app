import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/features/calendar/notifier/calendar_notifier.dart';
import 'package:oviora/features/calendar/repository/calendar_repo.dart';
import 'package:oviora/features/calendar/widget/day_symptoms.dart';
import 'package:oviora/features/calendar/widget/exercise_calendar.dart';
import 'package:oviora/features/calendar/widget/health_metrics.dart';
import 'package:oviora/features/calendar/widget/meal_calendar.dart';
import 'package:oviora/features/insights/widgets/cycle_history.dart';
import 'package:oviora/features/calendar/widget/cycle_insights.dart';
import 'package:oviora/features/calendar/widget/emoji_history.dart';
import 'package:oviora/widgets/period_info.dart';
import 'package:table_calendar/table_calendar.dart';

class Calendar extends ConsumerStatefulWidget {
  const Calendar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CalendarState();
}

class _CalendarState extends ConsumerState<Calendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();

  Map<DateTime, String> _cycleEvent(List<CycleEventData> events) {
    final map = <DateTime, String>{};
    for (var event in events) {
      final date = DateTime.tryParse(event.date);
      if (date == null) {
        continue;
      }
      final onlyDate = DateUtils.dateOnly(date);
      map[onlyDate] = event.eventType;
    }
    return map;
  }

  Color _eventColor(BuildContext context, String eventType) {
    switch (eventType) {
      case 'Heavy bleeding':
        return Colors.purple.shade900;
      case 'Normal bleeding':
        return Theme.of(context).colorScheme.primary;
      case 'Light bleeding':
        return Theme.of(context).colorScheme.primary.withValues(alpha: .25);
      case 'Spotting':
        return Theme.of(context).colorScheme.primary;
      case 'No bleeding':
        return Colors.transparent;
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  Widget _eventDayCell({
    required BuildContext context,
    required DateTime day,
    required String eventType,
  }) {
    final color = _eventColor(context, eventType);
    final isSpotting = eventType.trim() == 'Spotting'.trim();

    final isToday = DateUtils.isSameDay(day, DateTime.now());

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDay = day;
          _focusedDay = day;
        });
      },
      child: Container(
        margin: const EdgeInsets.all(6),
        height: 40,
        width: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color:
              // isToday
              //     ? Colors.transparent
              isSpotting ? Colors.transparent : color,
          border:
              //  isToday
              //     ?
              // Border.all(color: Colors.transparent, width: 2)
              (isSpotting ? DashedBorder(color: color, dashGap: 3) : null),
        ),
        child: isToday
            ? Column(
                mainAxisSize: .min,
                crossAxisAlignment: .center,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    '${day.day} ',
                    textAlign: TextAlign.center,

                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  //  SizedBox(height: 5),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                  ),
                ],
              )
            : Text(
                '${day.day} ',
                textAlign: TextAlign.center,

                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  String getCUrrentDate() {
    String date = '';
    String formatedDate = DateFormat('MMMM yyyy').format(_focusedDay);

    setState(() {
      date = formatedDate;
    });
    return date;
    // String formatedDate
  }

  @override
  Widget build(BuildContext context) {
    final cycle = ref
        .watch(calendarNotifier.notifier)
        .getEventsForMonth(_focusedDay);

    // final insights = ref.watch(insightsProvider);
    // final history = ref.watch(cycleHistoryProvider);
    final emoji = ref.watch(
      emojiHIstoryProvider(DateUtils.dateOnly(_selectedDay ?? DateTime.now())),
    );
    final symptoms = ref.watch(
      daySymptomsProvider(DateUtils.dateOnly(_selectedDay ?? DateTime.now())),
    );
    final healthMetric = ref.watch(
      healthMetricsProvider(DateUtils.dateOnly(_selectedDay ?? DateTime.now())),
    );

    final exercise = ref.watch(
      exerciseMetricsProvider(
        DateUtils.dateOnly(_selectedDay ?? DateTime.now()),
      ),
    );

    final meal = ref.watch(
      mealProvider(DateUtils.dateOnly(_selectedDay ?? DateTime.now())),
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ).copyWith(bottom: 0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'My Cycle',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 20),

                /// calendar
                Container(
                  //  height: 400,
                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(blue: .25),
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              getCUrrentDate(),
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    fontWeight: .bold,
                                  ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                periodInfo(
                                  context: context,
                                  periodType: 'HEAVY',
                                  color: Colors.purple.shade900,
                                ),
                                SizedBox(width: 15),
                                periodInfo(
                                  context: context,
                                  periodType: 'NORMAL',
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                SizedBox(width: 15),
                                periodInfo(
                                  context: context,
                                  periodType: 'LIGHT',
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: .25),
                                ),
                                SizedBox(width: 15),
                                periodInfo(
                                  context: context,
                                  periodType: 'SPOTTING',
                                  color: Theme.of(context).colorScheme.primary,
                                  isSpool: true,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      FutureBuilder<List<CycleEventData>>(
                        future: cycle,
                        builder: (context, snapshot) {
                          final eventMap = _cycleEvent(snapshot.data ?? []);

                          return TableCalendar(
                            currentDay: DateTime.now(),
                            availableGestures:
                                AvailableGestures.horizontalSwipe,
                            focusedDay: _focusedDay,
                            firstDay: DateTime.parse('1900-01-01'),
                            lastDay: DateTime.now().add(Duration(days: 365)),
                            headerStyle: HeaderStyle(
                              titleTextFormatter: (date, locale) => '',
                              formatButtonVisible: false,
                              leftChevronVisible: false,
                              rightChevronVisible: false,
                              titleTextStyle: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                            ),
                            daysOfWeekStyle: DaysOfWeekStyle(
                              weekdayStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                              weekendStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                              dowTextFormatter: (date, locale) =>
                                  DateFormat.E(locale).format(date)[0],
                            ),
                            calendarStyle: CalendarStyle(
                              defaultTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                              weekendTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),

                              outsideTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: .25),
                                  ),
                              todayTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                              selectedTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                              todayDecoration: BoxDecoration(
                                color: Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                              selectedDecoration: BoxDecoration(
                                color: Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                            ),
                            selectedDayPredicate: (day) {
                              return isSameDay(day, _selectedDay);
                            },
                            onDaySelected: (selectedDay, focusedDay) {
                              setState(() {
                                _selectedDay = selectedDay;
                                _focusedDay = focusedDay;
                              });
                            },
                            onPageChanged: (focusedDay) {
                              setState(() {
                                _focusedDay = focusedDay;
                              });
                            },
                            calendarBuilders: CalendarBuilders(
                              prioritizedBuilder: (context, day, focusedDay) {
                                final eventType =
                                    eventMap[DateUtils.dateOnly(day)];
                                if (eventType == null) return null;
                                return _eventDayCell(
                                  context: context,
                                  day: day,
                                  eventType: eventType,
                                );
                              },
                              outsideBuilder: (context, day, focusedDay) {
                                final eventType =
                                    eventMap[DateUtils.dateOnly(day)];
                                if (eventType == null) return null;
                                return _eventDayCell(
                                  context: context,
                                  day: day,
                                  eventType: eventType,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),
                exercise.when(
                  data: (data) {
                    return exerciseCalendar(
                      context: context,
                      exerciseInfo: data,
                    );
                  },
                  error: (error, stackTrace) => Text(
                    '$error',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  loading: () {
                    return exerciseCalendar(
                      context: context,
                      exerciseInfo: null,
                    );
                  },
                ),
                SizedBox(height: 20),
                meal.when(
                  data: (data) {
                    return mealCalendar(context: context, meal: data);
                  },
                  error: (error, stackTrace) => Text(
                    '$error',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  loading: () {
                    return mealCalendar(context: context, meal: null);
                  },
                ),

                SizedBox(height: 20),
                emoji.when(
                  data: (data) {
                    return emojiHistory(context: context, emojiHistory: data);
                  },
                  error: (error, stackTrace) => Text(
                    '$error',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  loading: () {
                    return emojiHistory(context: context, emojiHistory: []);
                  },
                ),
                SizedBox(height: 20),
                symptoms.when(
                  data: (data) {
                    return daySymptoms(context: context, symptoms: data);
                  },
                  error: (error, stackTrace) => Text(
                    '$error',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  loading: () {
                    return daySymptoms(context: context, symptoms: []);
                  },
                ),
                SizedBox(height: 20),
                healthMetric.when(
                  data: (data) {
                    return healthMetrics(context: context, healthMetrics: data);
                  },
                  error: (error, stackTrace) => Text(
                    '$error',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  loading: () {
                    return healthMetrics(context: context, healthMetrics: null);
                  },
                ),
                //space belpow
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
