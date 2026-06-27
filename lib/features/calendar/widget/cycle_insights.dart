import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/abstract.dart';

Widget cycleInsights({
  required BuildContext context,
  required CycleInsights insights,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
    ),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Insights',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Theme.of(context).colorScheme.surface.withValues(blue: .2),
            border: Border.all(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: .2),
            ),
          ),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'AVERAGE CYCLE',
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                  fontSize: 12,
                ),
              ),
              Text(
                '${insights.average}  days',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: .bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(
                    context,
                  ).colorScheme.surface.withValues(blue: .2),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: .2),
                  ),
                ),
                width: double.infinity,
                child: Column(
                  children: [
                    Text(
                      'LONGEST',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '${insights.longest} days',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(
                    context,
                  ).colorScheme.surface.withValues(blue: .2),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: .2),
                  ),
                ),
                width: double.infinity,
                child: Column(
                  children: [
                    Text(
                      'SHORTEST',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '${insights.shortest} days',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Theme.of(context).colorScheme.surface.withValues(blue: .2),
            border: Border.all(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: .2),
            ),
          ),
          width: double.infinity,
          child: Column(
            children: [
              Text(
                'TOTAL BLEEDING DAYS',
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 5),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${insights.totalBleedingDays} days',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                    ),
                    TextSpan(
                      text: ' all time',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Theme.of(context).colorScheme.surface.withValues(blue: .2),
            border: Border.all(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: .2),
            ),
          ),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'LAST MENSTRUAL DATE',
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                  fontSize: 12,
                ),
              ),
              Text(
                insights.lastPeriod == null
                    ? '-'
                    : DateUtils.isSameDay(insights.lastPeriod, DateTime.now())
                    ? 'Today'
                    : DateUtils.isSameDay(
                        insights.lastPeriod,
                        DateTime.now().subtract(const Duration(days: 1)),
                      )
                    ? 'Yesterday'
                    : DateFormat('MMM dd, yyyy').format(insights.lastPeriod!),

                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: .bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
