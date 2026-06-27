import 'package:flutter/material.dart';
import 'package:oviora/config/abstract.dart';

Widget insightsTree({
  required BuildContext context,
  required CycleInsights? insights,
}) {
  return Column(
    children: [
      Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'LOGGING STREAK',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .75),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '${insights?.loggingStreak ?? 0}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: .bold,
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 30,
                          ),
                      children: [
                        TextSpan(
                          text: ' days 🔥',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: .75),
                              ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Keep it up! Consistency is key to understanding your cycle better.',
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
          ),
        ],
      ),
      SizedBox(height: 15),

      Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(blue: .25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Text(
                    'AVERAGE CYCLE',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .75),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '${insights?.average ?? 0}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: .bold,
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 30,
                          ),
                      children: [
                        TextSpan(
                          text: ' days',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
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
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(blue: .25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Text(
                    'ALL BLEEDING DAYS',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .75),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '${insights?.totalBleedingDays ?? 0}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: .bold,
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 30,
                          ),
                      children: [
                        TextSpan(
                          text: ' days',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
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
            ),
          ),
        ],
      ),
      SizedBox(height: 15),
      Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(blue: .25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Text(
                    'LONGEST CYCLE',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .75),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '${insights?.longest ?? 0}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: .bold,
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 30,
                          ),
                      children: [
                        TextSpan(
                          text: ' days',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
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
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(blue: .25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Text(
                    'SHORTEST CYCLE',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .75),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '${insights?.shortest ?? 0}',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: .bold,
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 30,
                          ),
                      children: [
                        TextSpan(
                          text: ' days',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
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
            ),
          ),
        ],
      ),
    ],
  );
}
