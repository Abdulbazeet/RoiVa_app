import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget habitTracker({required BuildContext context}) {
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
        Row(
          children: [
            SvgPicture.asset(
              'assets/svgs/habit.svg',
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Diet Habits',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          'Track your daily diet habits to support your PCOS management. Consistency is key!',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 12,
          ),
        ),
      //  ListView.builder()
        // Here you can add checkboxes or toggles for each habit
      ],
    ),
  );
}
