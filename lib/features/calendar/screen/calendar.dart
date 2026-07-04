import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/database/app_database.dart';
import 'package:oviora/features/calendar/notifier/calendar_notifier.dart';
import 'package:oviora/features/calendar/widget/day_symptoms.dart';
import 'package:oviora/features/calendar/widget/exercise_calendar.dart';
import 'package:oviora/features/calendar/widget/health_metrics.dart';
import 'package:oviora/features/calendar/widget/meal_calendar.dart';
import 'package:oviora/features/calendar/widget/emoji_history.dart';
import 'package:oviora/model/cycle_prediction.dart';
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

  Color _fertilityColor(FertilityDayType fertilityType) {
    switch (fertilityType) {
      case FertilityDayType.fertile:
        return const Color(0xFF2BB3A3);
      case FertilityDayType.ovulation:
        return const Color(0xFFF4A7B9);
    }
  }

  Widget _legendItem({
    required BuildContext context,
    required String label,
    required Color color,
    bool isDashed = false,
    bool isOvulation = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .05),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 14,
            width: 14,
            decoration: BoxDecoration(
              color: isDashed || isOvulation
                  ? Colors.transparent
                  : color.withValues(alpha: .9),
              shape: BoxShape.circle,
              border: isDashed
                  ? DashedBorder(color: color, dashGap: 2)
                  : isOvulation
                  ? Border.all(color: color, width: 2)
                  : null,
            ),
            alignment: Alignment.center,
            child: isOvulation
                ? Container(
                    height: 5,
                    width: 5,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          ),
          SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 10,
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _legend(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _legendItem(
            context: context,
            label: 'Heavy',
            color: Colors.purple.shade900,
          ),
          SizedBox(width: 8),
          _legendItem(
            context: context,
            label: 'Normal',
            color: Theme.of(context).colorScheme.primary,
          ),
          SizedBox(width: 8),
          _legendItem(
            context: context,
            label: 'Light',
            color: Theme.of(context).colorScheme.primary.withValues(alpha: .35),
          ),
          SizedBox(width: 8),
          _legendItem(
            context: context,
            label: 'Spotting',
            color: Theme.of(context).colorScheme.primary,
            isDashed: true,
          ),
          SizedBox(width: 8),
          _legendItem(
            context: context,
            label: 'Fertile',
            color: _fertilityColor(FertilityDayType.fertile),
          ),
          SizedBox(width: 8),
          _legendItem(
            context: context,
            label: 'Ovulation',
            color: _fertilityColor(FertilityDayType.ovulation),
            isOvulation: true,
          ),
        ],
      ),
    );
  }

  Widget _cycleDayCell({
    required BuildContext context,
    required DateTime day,
    required String? eventType,
    required FertilityDayType? fertilityType,
  }) {
    final eventColor = eventType == null
        ? Colors.transparent
        : _eventColor(context, eventType);
    final fertilityColor = fertilityType == null
        ? null
        : _fertilityColor(fertilityType);
    final isSpotting = eventType?.trim() == 'Spotting'.trim();
    final isSelected = DateUtils.isSameDay(day, _selectedDay);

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
          color: isSpotting
              ? Colors.transparent
              : eventType != null
              ? eventColor
              : fertilityColor?.withValues(alpha: .18) ?? Colors.transparent,
          border: isSelected
              ? Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 2,
                )
              : isSpotting
              ? DashedBorder(color: eventColor, dashGap: 3)
              : fertilityColor != null
              ? Border.all(color: fertilityColor, width: 1)
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${day.day} ',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isToday)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget? _fertilityNote(BuildContext context, CyclePrediction? prediction) {
    final selectedDay = _selectedDay;
    if (selectedDay == null || prediction == null) {
      return null;
    }

    final fertilityType = prediction.typeFor(selectedDay);
    if (fertilityType == null) {
      return null;
    }

    final title = fertilityType == FertilityDayType.ovulation
        ? 'Estimated ovulation'
        : 'Predicted fertile window';
    final date = DateFormat('d MMMM, yyyy').format(selectedDay);
    final detail = prediction.isFallbackEstimate
        ? 'Based on your last logged period and a 28-day cycle estimate.'
        : 'Based on your logged period history and ${prediction.averageCycleLength}-day average cycle.';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _fertilityColor(fertilityType).withValues(alpha: .2),
              border: Border.all(color: _fertilityColor(fertilityType)),
            ),
            child: Icon(
              fertilityType == FertilityDayType.ovulation
                  ? Icons.favorite
                  : Icons.eco,
              size: 18,
              color: _fertilityColor(fertilityType),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '$date. $detail PCOS can make ovulation less predictable.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .75),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _predictionSummary(
    BuildContext context,
    CyclePrediction? prediction,
    AsyncValue<CyclePrediction?> predictionAsync,
  ) {
    final labelStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .7),
      fontWeight: FontWeight.w600,
    );
    final valueStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
      fontWeight: FontWeight.bold,
    );

    if (predictionAsync.isLoading) {
      return SizedBox(
        height: 48,
        child: Center(
          child: LinearProgressIndicator(
            minHeight: 2,
            color: _fertilityColor(FertilityDayType.fertile),
          ),
        ),
      );
    }

    if (prediction == null) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .05),
        ),
        child: Text(
          'Log a period to see your predicted fertile window.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: .75),
          ),
        ),
      );
    }

    final ovulationDate = DateFormat(
      'd MMM',
    ).format(prediction.estimatedOvulationDate);
    final fertileStart = DateFormat(
      'd MMM',
    ).format(prediction.fertileWindowStart);
    final fertileEnd = DateFormat('d MMM').format(prediction.fertileWindowEnd);
    final estimateText = prediction.isFallbackEstimate
        ? '28-day estimate'
        : '${prediction.averageCycleLength}-day average';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .05),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Next ovulation', style: labelStyle),
                SizedBox(height: 3),
                Text(ovulationDate, style: valueStyle),
              ],
            ),
          ),
          Container(
            height: 36,
            width: 1,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: .12),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fertile window', style: labelStyle),
                SizedBox(height: 3),
                Text('$fertileStart - $fertileEnd', style: valueStyle),
              ],
            ),
          ),
          Tooltip(
            message: '$estimateText. PCOS can make ovulation less predictable.',
            child: Icon(
              Icons.info_outline,
              size: 18,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: .6),
            ),
          ),
        ],
      ),
    );
  }

  String getCUrrentDate() {
    return DateFormat('MMMM yyyy').format(_focusedDay);
  }

  @override
  Widget build(BuildContext context) {
    final cycle = ref
        .watch(calendarNotifier.notifier)
        .getEventsForMonth(_focusedDay);
    final predictionAsync = ref.watch(cyclePredictionProvider);
    final cyclePrediction = switch (predictionAsync) {
      AsyncData(:final value) => value,
      _ => null,
    };
    final fertilityNote = _fertilityNote(context, cyclePrediction);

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
                            _predictionSummary(
                              context,
                              cyclePrediction,
                              predictionAsync,
                            ),
                            SizedBox(height: 12),
                            _legend(context),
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
                                final fertilityType = cyclePrediction?.typeFor(
                                  day,
                                );
                                if (eventType == null &&
                                    fertilityType == null) {
                                  return null;
                                }
                                return _cycleDayCell(
                                  context: context,
                                  day: day,
                                  eventType: eventType,
                                  fertilityType: fertilityType,
                                );
                              },
                              outsideBuilder: (context, day, focusedDay) {
                                final eventType =
                                    eventMap[DateUtils.dateOnly(day)];
                                final fertilityType = cyclePrediction?.typeFor(
                                  day,
                                );
                                if (eventType == null &&
                                    fertilityType == null) {
                                  return null;
                                }
                                return _cycleDayCell(
                                  context: context,
                                  day: day,
                                  eventType: eventType,
                                  fertilityType: fertilityType,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                if (fertilityNote != null) ...[
                  SizedBox(height: 20),
                  fertilityNote,
                ],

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
