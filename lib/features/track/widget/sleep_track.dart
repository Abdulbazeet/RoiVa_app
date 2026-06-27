import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Widget sleepTrack({
  required BuildContext context,
  required Function(int?) onSelected,
  required int? sleepIndex,
  required List<String> sleep,
  required Function(int?) onSleepSelected,
}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
    ),
    padding: EdgeInsets.all(15),
    child: Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/svgs/moon.svg',
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Sleep Quality',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 45,
          child: ListView(
            shrinkWrap: true,
            scrollDirection: .horizontal,
            children: [
              Wrap(
                spacing: 10,
                children: List.generate(sleep.length, (index) {
                  final sleepHour = sleep[index];
                  bool selected = sleepIndex == index;
                  return ChoiceChip(
                    label: Text(
                      sleepHour,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    selected: selected,
                    onSelected: (selected) {
                      // setState();
                      if (selected) {
                        onSelected(index);
                        onSleepSelected(index);
                        // sleepIndex = index;
                      } else {
                        onSelected(null);
                        // sleepIndex = null;
                      }
                    },
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(blue: .2),
                    selectedColor: Theme.of(context).colorScheme.primary,
                    checkmarkColor: Theme.of(context).colorScheme.onSurface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(
                        color: !selected
                            ? Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: .2)
                            : Colors.transparent,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
