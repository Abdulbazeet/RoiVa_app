import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/abstract.dart';

Widget cycleHistory({
  required BuildContext context,
  required List<CycleHistory>? history,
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
          'Cycle History',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
        ),
        SizedBox(height: 10),
        // history is  not empty
        if (history != null && history.isNotEmpty) ...[
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: history.length < 5 ? history.length : 5,
            separatorBuilder: (context, index) {
              return Divider(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: .25),
              );
            },
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "${DateFormat('MMMM d').format(history[index].startDate)} - ${DateFormat('MMMM d').format(history[index].endDate)}",
                          // 'MARCH 20 - APRIL 7',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "${DateFormat('yyyy').format(history[index].endDate)} ",
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: .75),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          '${history[index].duration} ${history[index].duration > 1 ? 'days' : 'day'}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                        ),
                        Text(
                          'Duration',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: .75),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          Divider(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: .25),
          ),

          //  SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () {
                context.push('/cycle-history');
              },
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    'View full history',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: .bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.arrow_right_alt_sharp,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
            ),
          ),
        ],

        if (history == null || history.isEmpty) ...[
          Center(
            child: Text(
              'No history available',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: .75),
                fontSize: 12,
              ),
              textAlign: .center,
            ),
          ),
        ],
      ],
    ),
  );
}
