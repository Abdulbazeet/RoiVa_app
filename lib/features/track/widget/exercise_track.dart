import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oviora/config/utils.dart';

Widget exerciseTrack({
  required BuildContext context,
  required List<String> selectedExercises,
  required Function(String) onExerciseSelected,
  required Function(int) onSelected,
  required bool hasSelectedExercises,
  required int selectedTime,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(20),
    ),
    padding: EdgeInsets.all(15),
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
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: List.generate(Utils.exercises.length, (index) {
            final exercise = Utils.exercises[index];
            final isSelected = selectedExercises.contains(exercise);
            return FilterChip(
              label: Text(
                exercise,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) => onExerciseSelected(exercise),
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surface.withValues(blue: .2),
              selectedColor: Theme.of(context).colorScheme.primary,

              checkmarkColor: Theme.of(context).colorScheme.onSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(
                  color: !isSelected
                      ? Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: .2)
                      : Colors.transparent,
                ),
              ),
            );
          }),
        ),
        AnimatedSwitcher(
          duration: Duration(milliseconds: 400),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final slideAnimation =
                Tween<Offset>(
                  begin: Offset(0, -0.08),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                );

            return ClipRect(
              child: FadeTransition(
                opacity: animation,
                child: SizeTransition(
                  sizeFactor: animation,
                  axisAlignment: -1,
                  child: SlideTransition(
                    position: slideAnimation,
                    child: child,
                  ),
                ),
              ),
            );
          },
          child: hasSelectedExercises
              ? Padding(
                  key: ValueKey('exercise-time-visible'),
                  padding: EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Divider(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .2),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 35,
                        child: ListView(
                          shrinkWrap: true,
                          scrollDirection: .horizontal,
                          children: List.generate(Utils.exerciseTimes.length, (
                            index,
                          ) {
                            bool isSelected = selectedTime == index;
                            return GestureDetector(
                              onTap: () {
                                onSelected(index);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 8,
                                ),
                                margin: EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context).colorScheme.surface
                                            .withValues(blue: .2),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  Utils.exerciseTimes[index],
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(key: ValueKey('exercise-time-hidden')),
        ),
        SizedBox(height: 10),
        Text(
          'Any movement that feels good for your body counts. You can select multiple types.',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface,
            fontStyle: .italic,
          ),
        ),
      ],
    ),
  );
}
