import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

List<String> sleep = ['3h', '4h', '5h', '6h', '7h', '8h', '9h+'];

Widget dashboardMetrics({
  required BuildContext context,
  int? waterIntake,
  int? sleepHours,
}) {
  return Row(
    children: [
      Expanded(
        child: Container(
          height: 135,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SvgPicture.asset(
                'assets/svgs/water.svg',
                height: 30,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.primary,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(height: 10),

              waterIntake == null
                  ? Text(
                      'No logged intake',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                      ),
                    )
                  : RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '$waterIntake',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: .bold),
                          ),
                          TextSpan(
                            text: '/8',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: .75),
                                ),
                          ),
                        ],
                      ),
                    ),
              Text(
                'Glasses of water',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                ),
              ),
              SizedBox(height: 10),
              LinearProgressIndicator(
                value: waterIntake != null ? waterIntake / 8 : 0,
                color: Theme.of(context).colorScheme.primary,
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: .25),
              ),
            ],
          ),
        ),
      ),
      SizedBox(width: 10),
      Expanded(
        child: Container(
          height: 135,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SvgPicture.asset(
                'assets/svgs/moon.svg',
                height: 30,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.primary,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(height: 10),
              // Spacer(),
              sleepHours == null
                  ? Text(
                      'No sleep \nlogged',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: .bold,
                        fontStyle: .italic,
                        fontSize: 12,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                      ),
                    )
                  : RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: sleep[sleepHours].toString(),
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: .bold),
                          ),
                          TextSpan(
                            text: '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: .75),
                                ),
                          ),
                        ],
                      ),
                    ),
              Text(
                'Last night',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                ),
              ),
              SizedBox(height: 10),
              LinearProgressIndicator(
                value: sleepHours != null ? (sleepHours + 3) / 8 : 0,
                color: Theme.of(context).colorScheme.primary,
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: .25),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
