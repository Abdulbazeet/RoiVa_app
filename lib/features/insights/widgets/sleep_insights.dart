import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

Widget sleepInsights({
  required BuildContext context,
  Map<String, double>? sleepTrend,
}) {
  final sleepDataEntries = sleepTrend?.entries.toList() ?? [];
  final sleepData = sleepDataEntries.map((e) => e.value).toList();
  final days = sleepDataEntries.map((e) => e.key).toList();
  final avgSleep = sleepData.isNotEmpty
      ? (sleepData.reduce((a, b) => a + b) / sleepData.length).toStringAsFixed(
          1,
        )
      : '0.0';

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
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              'Sleep Trend',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: .bold,
              ),
            ),
            Text(
              'Average $avgSleep hrs',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: .w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        if (sleepData.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'No sleep data available',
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
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 10,
                minY: 0,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 2,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withValues(alpha: 0.1),
                    strokeWidth: 1,
                  ),
                ),
                barGroups: List.generate(
                  sleepData.length,
                  (index) => BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: sleepData[index],
                        width: 25,
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        return index < days.length
                            ? Padding(
                                padding: EdgeInsets.only(top: 8.0),
                                child: Text(
                                  days[index],
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodySmall?.copyWith(fontSize: 12),
                                ),
                              )
                            : SizedBox.shrink();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 2,
                      getTitlesWidget: (value, meta) => Text(
                        '${value.toInt()}h',
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(fontSize: 10),
                      ),
                      reservedSize: 40,
                    ),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        '${rod.toY.toStringAsFixed(1)} hrs',
                        Theme.of(context).textTheme.bodySmall!.copyWith(
                          // color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
