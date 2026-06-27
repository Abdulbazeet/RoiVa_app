import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oviora/model/daily_log.dart';

Widget exerciseCalendar({
  required BuildContext context,
  required ExerciseInfo? exerciseInfo,
}) {
  final selectedExercises = exerciseInfo?.exercise ?? const <String>[];
  final duration = exerciseInfo?.duration;
  final hasExercise = selectedExercises.isNotEmpty;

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
        Row(
          children: [
            SvgPicture.asset(
              'assets/svgs/exercise.svg',
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Exercise',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        if (!hasExercise)
          Center(
            child: Text(
              'No exercise recorded for this day.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: .75),
              ),
            ),
          )
        else ...[
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: selectedExercises.map((exercise) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                   decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: .2),
                  ),
                  borderRadius: BorderRadius.circular(15),
                  color: Theme.of(
                    context,
                  ).colorScheme.surface.withValues(blue: .2),
                ),
                child: Text(
                  exercise,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              );
            }).toList(),
          ),
          if (duration != null && duration.isNotEmpty) ...[
            SizedBox(height: 12),
            Divider(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: .2),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'Duration',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .75),
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                     decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: .2),
                    ),
                    borderRadius: BorderRadius.circular(15),
                    color: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(blue: .2),
                  ),
                  child: Text(
                    duration,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ],
          SizedBox(height: 10),
          Text(
            'Any movement that feels good for your body counts.',
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurface,
              fontStyle: .italic,
            ),
          ),
        ],
      ],
    ),
  );
}
