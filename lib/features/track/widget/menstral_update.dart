import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/config/utils.dart';

Widget menstralUpdate({
  required BuildContext context,
  required String? lastPeriod,
  required int? cyclePhaseIndex,
  required Function(int?) onClicked,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(10),
    ),
    padding: EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Menstral Cycle Update',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: .bold,
          ),
        ),
        SizedBox(height: 10),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Last period: ',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              TextSpan(
                text: lastPeriod ?? '-',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15),
        Column(
          crossAxisAlignment: .start,
          children: [
            cyclePhaseIndex == null
                ? Center(
                    child: Text(
                      'No menstrual update logged. Tap below to add.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .75),
                      ),
                    ),
                  )
                : Container(
                    // height: 35,
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Theme.of(
                        context,
                      ).colorScheme.surface.withValues(blue: .2),
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: .2),
                      ),
                    ),
                    width: double.infinity,
                    child: Text(
                      Utils.cyclePhases[cyclePhaseIndex],
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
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
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    isScrollControlled: true,

                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.surface.withValues(blue: .25),

                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, innerState) {
                          return Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              mainAxisSize: .min,
                              children: [
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text(
                                      'Log your feelings',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(fontWeight: .bold),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        onClicked(cyclePhaseIndex);
                                        context.pop();
                                      },
                                      child: Text('Done'),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                ListView(
                                  shrinkWrap: true,
                                  scrollDirection: .vertical,
                                  children: List.generate(
                                    Utils.cyclePhases.length,
                                    (index) {
                                      final cyclePhase =
                                          Utils.cyclePhases[index];
                                      bool selected = cyclePhaseIndex == index;
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 10,
                                        ),
                                        child: SizedBox(
                                          width: double.infinity,

                                          child: ChoiceChip(
                                            label: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                cyclePhase,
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
                                            selected: selected,
                                            onSelected: (selected) async {
                                              innerState(() {
                                                if (selected) {
                                                  cyclePhaseIndex = index;
                                                } else {
                                                  cyclePhaseIndex = null;
                                                }
                                              });
                                            },
                                            backgroundColor: Theme.of(context)
                                                .colorScheme
                                                .surface
                                                .withValues(blue: .2),
                                            selectedColor: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                            checkmarkColor: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              side: BorderSide(
                                                color: !selected
                                                    ? Theme.of(context)
                                                          .colorScheme
                                                          .primary
                                                          .withValues(alpha: .2)
                                                    : Colors.transparent,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                child: Text('Log cycle update'),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
