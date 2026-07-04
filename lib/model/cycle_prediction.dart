enum FertilityDayType { fertile, ovulation }

class CyclePrediction {
  const CyclePrediction({
    required this.periodStarts,
    required this.averageCycleLength,
    required this.lastPeriodStart,
    required this.predictedNextPeriodStart,
    required this.estimatedOvulationDate,
    required this.fertileWindowStart,
    required this.fertileWindowEnd,
    required this.isFallbackEstimate,
  });

  final List<DateTime> periodStarts;
  final int averageCycleLength;
  final DateTime lastPeriodStart;
  final DateTime predictedNextPeriodStart;
  final DateTime estimatedOvulationDate;
  final DateTime fertileWindowStart;
  final DateTime fertileWindowEnd;
  final bool isFallbackEstimate;

  static const int fallbackCycleLength = 28;
  static const int lutealPhaseLength = 14;
  static const int fertileDaysBeforeOvulation = 5;

  static CyclePrediction? fromBleedingDates(List<DateTime> bleedingDates) {
    final starts = periodStartsFromBleedingDates(bleedingDates);
    if (starts.isEmpty) {
      return null;
    }

    final cycleLengths = <int>[];
    for (var i = 1; i < starts.length; i++) {
      cycleLengths.add(starts[i].difference(starts[i - 1]).inDays);
    }

    final isFallbackEstimate = cycleLengths.isEmpty;
    final averageCycleLength = isFallbackEstimate
        ? fallbackCycleLength
        : cycleLengths.reduce((a, b) => a + b) ~/ cycleLengths.length;

    final lastPeriodStart = starts.last;
    final predictedNextPeriodStart = lastPeriodStart.add(
      Duration(days: averageCycleLength),
    );
    final estimatedOvulationDate = predictedNextPeriodStart.subtract(
      const Duration(days: lutealPhaseLength),
    );
    final fertileWindowStart = estimatedOvulationDate.subtract(
      const Duration(days: fertileDaysBeforeOvulation),
    );

    return CyclePrediction(
      periodStarts: starts,
      averageCycleLength: averageCycleLength,
      lastPeriodStart: lastPeriodStart,
      predictedNextPeriodStart: predictedNextPeriodStart,
      estimatedOvulationDate: estimatedOvulationDate,
      fertileWindowStart: fertileWindowStart,
      fertileWindowEnd: estimatedOvulationDate,
      isFallbackEstimate: isFallbackEstimate,
    );
  }

  static List<DateTime> periodStartsFromBleedingDates(
    List<DateTime> bleedingDates,
  ) {
    final sortedDates = bleedingDates.map(dateOnly).toSet().toList()..sort();
    if (sortedDates.isEmpty) {
      return [];
    }

    final starts = <DateTime>[sortedDates.first];
    for (var i = 1; i < sortedDates.length; i++) {
      final previous = sortedDates[i - 1];
      final current = sortedDates[i];
      if (current.difference(previous).inDays > 1) {
        starts.add(current);
      }
    }

    return starts;
  }

  FertilityDayType? typeFor(DateTime day) {
    final date = dateOnly(day);
    if (date == estimatedOvulationDate) {
      return FertilityDayType.ovulation;
    }
    if (!date.isBefore(fertileWindowStart) && !date.isAfter(fertileWindowEnd)) {
      return FertilityDayType.fertile;
    }
    return null;
  }

  static DateTime dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
}
