import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oviora/features/home/notifier/home_notifier.dart';

String _formatLastPeriodDate(DateTime? lastPeriodDate) {
  if (lastPeriodDate == null) {
    return '-';
  }

  final dayDifference = DateTime.now()
      .difference(DateUtils.dateOnly(lastPeriodDate))
      .inDays;

  if (dayDifference == 1) {
    return 'Yesterday';
  }
  if (dayDifference == 0) {
    return 'Today';
  }

  final isCurrentYear = lastPeriodDate.year == DateTime.now().year;
  if (isCurrentYear) {
    return DateFormat('MMMM d').format(lastPeriodDate);
  } else {
    return DateFormat('MMMM d, yyyy').format(lastPeriodDate);
  }
}

Widget dashboardCycle({
  required BuildContext context,
  required int? cycleDay,
  required int? cycleLength,
  required DateTime? lastPeriodDate,
  required int? averageCycle,
  required int? loggingStreak,
  Ref? ref,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          "My Cycle",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
        ),

        SizedBox(height: 10),
        Row(
          crossAxisAlignment: .center,
          children: [
            SizedBox(
              width: 70,
              height: 70,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CircularProgressIndicator(
                      value: .75,
                      strokeWidth: 6,
                      color: Theme.of(context).colorScheme.primary,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: .2),
                      year2023: false,
                    ),
                  ),
                  Center(
                    child: Text(
                      "Day ${cycleDay ?? '-'}",
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10),
            Row(
              children: [
                Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .center,

                  children: [
                    Text(
                      'LAST PERIOD',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                      ),
                    ),

                    Text(
                      lastPeriodDate != null
                          ? _formatLastPeriodDate(lastPeriodDate)
                          : '-',
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(fontWeight: .bold),
                    ),
                  ],
                ),
                SizedBox(width: 10),
                SizedBox(
                  height: 60,
                  child: VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .25),
                  ),
                ),
                SizedBox(width: 10),
                SizedBox(
                  width: 100,
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .center,

                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'LAST CYCLE',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: .75),
                                  ),
                            ),
                            TextSpan(
                              text:
                                  '\n${cycleLength != null ? cycleLength : '-'} days',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    fontWeight: .bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        thickness: 1,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .25),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'AVERAGE CYCLE',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: .75),
                                  ),
                            ),
                            TextSpan(
                              text:
                                  '\n${averageCycle != null ? averageCycle : '-'} days',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    fontWeight: .bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        Divider(
          //  height: 30,
          thickness: 1,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .25),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
           

            Row(
              children: [
                Text('🔥'),
                SizedBox(width: 10),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: loggingStreak.toString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: .bold,
                        ),
                      ),
                      TextSpan(
                        text: ' day logging streak',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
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
          ],
        ),
      ],
    ),
  );
}
