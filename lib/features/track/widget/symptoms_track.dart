import 'package:flutter/material.dart';

Widget symptomTrack({
  required BuildContext context,
  required List<String> selectedSymptoms,
  required TextEditingController customSymptomsController,
  required List<String> mergedSymptoms,
  required Function setState,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(20),
    ),
    padding: EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Daily Symptoms',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
        ),
        SizedBox(height: 10),
        selectedSymptoms.isNotEmpty
            ? Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(selectedSymptoms.length, (index) {
                  final symptom = selectedSymptoms[index];
                  final isSelected = selectedSymptoms.contains(symptom);
                  return FilterChip(
                    label: Text(
                      symptom,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    //selected: isSelected,
                    onSelected: (selected) {
                      // setState(() {
                      //   selectedSymptoms.removeAt(index);
                      // });
                    },

                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(blue: .2),
                    selectedColor: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(blue: .2),

                    checkmarkColor: Theme.of(context).colorScheme.onSurface,
                    showCheckmark: false,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: .2),
                      ),
                    ),
                  );
                }),
              )
            : Center(
                child: Text(
                  'No symptoms added yet. Tap below to add.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .75),
                  ),
                ),
              ),
        SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                isScrollControlled: true,

                backgroundColor: Theme.of(
                  context,
                ).colorScheme.surface.withValues(blue: .25),
                builder: (context) {
                  return StatefulBuilder(
                    builder: (context, innerState) {
                      final keyboardInset = MediaQuery.of(
                        context,
                      ).viewInsets.bottom;

                      return AnimatedPadding(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                        padding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 10,
                          bottom: keyboardInset + 10,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: .min,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Select Symptoms',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: .bold),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      setState(() {});
                                      Navigator.pop(context);
                                    },
                                    child: Text('Done'),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                spacing: 10,
                                children: List.generate(mergedSymptoms.length, (
                                  index,
                                ) {
                                  final symptom = mergedSymptoms[index];
                                  bool selected = selectedSymptoms.contains(
                                    symptom,
                                  );
                                  return FilterChip(
                                    label: Text(
                                      symptom,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                          ),
                                    ),
                                    selected: selected,
                                    onSelected: (selected) {
                                      innerState(() {
                                        if (selected) {
                                          selectedSymptoms.add(symptom);
                                        } else {
                                          selectedSymptoms.remove(symptom);
                                        }
                                      });
                                    },
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.surface.withValues(blue: .2),
                                    selectedColor: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    checkmarkColor: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      side: BorderSide(
                                        color: !selected
                                            ? Theme.of(context)
                                                  .colorScheme
                                                  .primary
                                                  .withValues(alpha: .2)
                                            : Colors.transparent,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: customSymptomsController,
                                      textInputAction: TextInputAction.newline,
                                      maxLines: null,
                                      decoration: InputDecoration(
                                        hintText: 'Custom symptoms',
                                        hintStyle: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: .5),
                                            ),
                                      ),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                          ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  IconButton(
                                    onPressed: () {
                                      innerState(() {
                                        if (customSymptomsController
                                            .text
                                            .isNotEmpty) {
                                          selectedSymptoms.add(
                                            customSymptomsController.text,
                                          );
                                          mergedSymptoms.add(
                                            customSymptomsController.text,
                                          );
                                          customSymptomsController.clear();
                                        }
                                      });
                                    },
                                    icon: Icon(Icons.send),
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
            child: Text('Manage symptoms'),
          ),
        ),
      ],
    ),
  );
}
