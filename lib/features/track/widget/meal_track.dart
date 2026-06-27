import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oviora/config/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget mealTrack({
  required BuildContext context,
  required Map<String, List<List<String>>> plan,
  required List<int?> slotSelection,
  required Function(int slotIndex, int optionIndex) onOptionSelected,
}) {
  int completedCount = slotSelection.where((s) => s != null).length;

  return Container(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(20),
    ),
    padding: EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/svgs/cutlery.svg',
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Today\'s Meal Suggestions',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 5),
        Divider(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .2),
        ),
        SizedBox(height: 5),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: plan.length,
          separatorBuilder: (_, __) => Divider(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: .2),
          ),
          itemBuilder: (context, slotIndex) {
            final mealKey = plan.keys.elementAt(slotIndex);
            final options = plan.values.elementAt(slotIndex);
            final selectedOption = slotSelection[slotIndex];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 6),
                Text(
                  mealKey.toUpperCase(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 6),
                ...options.asMap().entries.map((entry) {
                  final optionIndex = entry.key;
                  final meals = entry.value;
                  final isSelected = selectedOption == optionIndex;

                  return GestureDetector(
                    onTap: () => onOptionSelected(slotIndex, optionIndex),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 6),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: .15)
                            : Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: .05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            size: 18,
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(
                                    context,
                                  ).colorScheme.onSurface.withValues(alpha: .4),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              meals.join(', '),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: 11,
                                    color: isSelected
                                        ? Theme.of(
                                            context,
                                          ).colorScheme.onSurface
                                        : Theme.of(context)
                                              .colorScheme
                                              .onSurface
                                              .withValues(alpha: .6),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                SizedBox(height: 4),
              ],
            );
          },
        ),
        Divider(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .2),
        ),
        SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progress',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontSize: 12),
            ),
            Text(
              '$completedCount/${plan.length} selected',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontSize: 12),
            ),
          ],
        ),
        SizedBox(height: 10),
        LinearProgressIndicator(
          value: plan.isNotEmpty ? completedCount / plan.length : 0,
          color: Theme.of(context).colorScheme.primary,
          backgroundColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: .25),
        ),
        SizedBox(height: 10),
      ],
    ),
  );
}
