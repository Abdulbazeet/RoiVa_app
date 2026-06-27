import 'package:flutter/material.dart';

Widget daySymptoms({required BuildContext context, required List? symptoms}) {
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
          'Symptoms',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
        ),
        SizedBox(height: 10),
        symptoms!.isEmpty
            ? Center(
                child: Text(
                  'No symptoms recorded for this day.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontSize: 12, color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .75),
                  ),
                
                ),
              )
            : Wrap(
                spacing: 10,
                runSpacing: 10,
                children: symptoms.map((symptom) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                      symptom,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        //    color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  );
                }).toList(),
              ),
      ],
    ),
  );
}
