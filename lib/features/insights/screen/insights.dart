import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/config/enums.dart';
import 'package:oviora/features/insights/notifier/insights_notifier.dart';
import 'package:oviora/features/insights/widgets/cycle_history.dart';
import 'package:oviora/features/insights/widgets/insights_tree.dart';
import 'package:oviora/features/insights/widgets/sleep_insights.dart';
import 'package:oviora/features/insights/widgets/symptoms_insights.dart';

class Insights extends ConsumerStatefulWidget {
  const Insights({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _InsightsState();
}

class _InsightsState extends ConsumerState<Insights> {
  List<String> timeFrames = [
    'Last 7 days',
    'Last 30 days',
    'Last 3 months',
    'All Time',
  ];
  int index = 2;
  @override
  Widget build(BuildContext context) {
    final timePeriod = TimePeriod.values[index];
    final insightsAsync = ref.watch(mainInsights(timePeriod));
    final symptomFrequencyAsync = ref.watch(
      symptomFrequencyProvider(timePeriod),
    );
    final sleepTrendAsync = ref.watch(sleepTrendProvider(timePeriod));
    final cycleHistoryAsync = ref.watch(cycleHistoryProvider(timePeriod));

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0).copyWith(bottom: 0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Insights',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: .horizontal,
                    itemCount: timeFrames.length,
                    itemBuilder: (context, index) {
                      bool isSelected = index == this.index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            this.index = index;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          margin: EdgeInsets.only(right: 10),
                          alignment: .center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(
                                    context,
                                  ).colorScheme.surface.withValues(blue: .25),
                            border: isSelected
                                ? null
                                : Border.all(
                                    color: Theme.of(context).colorScheme.primary
                                        .withValues(alpha: .25),
                                  ),
                          ),
                          child: Text(
                            timeFrames[index],
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 40),
                insightsAsync.when(
                  data: (insights) => insightsTree(
                    context: context,
                    insights: insights as dynamic,
                  ),
                  loading: () => insightsTree(context: context, insights: null),
                  error: (error, stack) =>
                      Center(child: Text('Error loading insights')),
                ),
                SizedBox(height: 20),
                symptomFrequencyAsync.when(
                  data: (symptoms) => symptomsInsights(
                    context: context,
                    symptoms: symptoms as dynamic,
                  ),
                  loading: () =>
                      symptomsInsights(context: context, symptoms: null),
                  error: (error, stack) =>
                      Center(child: Text('Error loading symptoms')),
                ),
                SizedBox(height: 20),
                sleepTrendAsync.when(
                  data: (sleepTrend) =>
                      sleepInsights(context: context, sleepTrend: sleepTrend),
                  loading: () =>
                      sleepInsights(context: context, sleepTrend: null),
                  error: (error, stack) =>
                      Center(child: Text('Error loading sleep data')),
                ),

                SizedBox(height: 20),
                cycleHistoryAsync.when(
                  data: (history) => cycleHistory(
                    context: context,
                    history: history as dynamic,
                  ),
                  loading: () => cycleHistory(context: context, history: null),
                  error: (error, stack) => Center(
                    child: Text(
                      'Error loading cycle history',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                    ),
                  ),
                ),

                // bottom
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
