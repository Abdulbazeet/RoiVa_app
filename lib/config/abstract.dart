// ignore_for_file: public_member_api_docs, sort_constructors_first
class CycleHistory {
  final DateTime startDate;
  final DateTime endDate;
  final int duration;

  CycleHistory({
    required this.startDate,
    required this.endDate,
    required this.duration,
  });
}

class CycleInsights {
  final int average;
  final int longest;
  final int shortest;
  final int totalBleedingDays;
  final DateTime? lastPeriod;
  final int loggingStreak;

  CycleInsights({
    required this.average,
    required this.longest,
    required this.shortest,
    required this.totalBleedingDays,
    required this.lastPeriod,
    this.loggingStreak = 0,
  });
}

class HealthMetrics {
  final double weight;
  final int glassOfWater;
  HealthMetrics({required this.weight, required this.glassOfWater});
}
