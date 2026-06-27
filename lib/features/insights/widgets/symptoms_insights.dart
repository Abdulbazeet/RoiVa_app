import 'package:flutter/material.dart';

Widget symptomsInsights({
  required BuildContext context,
  Map<String, int>? symptoms,
}) {
  final symptomsList = symptoms?.entries.toList() ?? [];
  final totalSymptoms = symptomsList.fold<int>(0, (sum, e) => sum + e.value);

  return Container(
    padding: EdgeInsets.all(15),
    width: double.infinity,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Symptoms Frequency',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
        ),
        SizedBox(height: 10),
        if (symptomsList.isEmpty)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'No symptoms logged',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                  fontSize: 12,
                ),
              ),
            ),
          )
        else
          ...symptomsList.map((entry) {
            final percentage = totalSymptoms > 0
                ? (entry.value / totalSymptoms * 100)
                : 0.0;
            return Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          entry.key.toUpperCase(),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: .bold,
                                fontSize: 12,
                              ),
                        ),
                      ),
                      SizedBox(width: 20),

                      Expanded(
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              height: 12,
                              child: LinearProgressIndicator(
                                value: totalSymptoms > 0
                                    ? entry.value / totalSymptoms
                                    : 0,
                                minHeight: 7,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                           
                            Text(
                              '${percentage.toStringAsFixed(0)}%',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    // fontWeight: .bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
      ],
    ),
  );
}
