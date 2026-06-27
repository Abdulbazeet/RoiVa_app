import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oviora/model/daily_log.dart';

Widget mealCalendar({required BuildContext context, required MealModel? meal}) {
final plan = meal?.selectedPlan ?? const <String, List<List<String>>>{};
  final slotSelection = meal?.slotSelection ?? const <int?>[];

  final completedCount = slotSelection.where((s) => s != null).length;
  final hasMeals = plan.isNotEmpty;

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
              'assets/svgs/cutlery.svg',
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Meals',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        if (!hasMeals)
          Center(
            child: Text(
              'No meals recorded for this day.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: .75),
              ),
            ),
          )
        else ...[
          Divider(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: .2),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: plan.length,
            separatorBuilder: (context, index) => Divider(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: .2),
            ),
            itemBuilder: (context, index) {
              final mealName = plan.keys.elementAt(index);
           final options = plan[mealName] ?? const <List<String>>[];

              final selectedIndex = index < slotSelection.length
                  ? slotSelection[index]
                  : null;

              final isCompleted = selectedIndex != null;
              return Row(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      isCompleted
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                      color: isCompleted
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: .5),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          mealName.toUpperCase(),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                  if (selectedIndex != null &&
                            selectedIndex >= 0 &&
                            selectedIndex < options.length)
                          Text(
                            options[selectedIndex].join(', '),
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall?.copyWith(fontSize: 11),
                          )
                        else
                          Text(
                            'No option selected',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          Divider(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: .2),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'Progress',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontSize: 12),
              ),
              Text(
                '$completedCount/${plan.length} completed',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 10),
          LinearProgressIndicator(
            value: completedCount / plan.length,
            color: Theme.of(context).colorScheme.primary,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: .25),
          ),
        ],
      ],
    ),
  );
}
