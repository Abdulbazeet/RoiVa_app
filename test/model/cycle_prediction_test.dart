import 'package:flutter_test/flutter_test.dart';
import 'package:oviora/model/cycle_prediction.dart';

void main() {
  group('CyclePrediction', () {
    test('groups consecutive bleeding days into period starts', () {
      final starts = CyclePrediction.periodStartsFromBleedingDates([
        DateTime(2026, 7, 1),
        DateTime(2026, 7, 2),
        DateTime(2026, 7, 3),
        DateTime(2026, 7, 29),
        DateTime(2026, 7, 30),
      ]);

      expect(starts, [DateTime(2026, 7, 1), DateTime(2026, 7, 29)]);
    });

    test('predicts ovulation from average period-start gaps', () {
      final prediction = CyclePrediction.fromBleedingDates([
        DateTime(2026, 6, 3),
        DateTime(2026, 6, 4),
        DateTime(2026, 7, 1),
        DateTime(2026, 7, 2),
        DateTime(2026, 7, 29),
      ]);

      expect(prediction, isNotNull);
      expect(prediction!.averageCycleLength, 28);
      expect(prediction.predictedNextPeriodStart, DateTime(2026, 8, 26));
      expect(prediction.estimatedOvulationDate, DateTime(2026, 8, 12));
      expect(prediction.fertileWindowStart, DateTime(2026, 8, 7));
      expect(prediction.fertileWindowEnd, DateTime(2026, 8, 12));
      expect(prediction.isFallbackEstimate, isFalse);
    });

    test('uses a fallback estimate when only one period is known', () {
      final prediction = CyclePrediction.fromBleedingDates([
        DateTime(2026, 7, 1),
        DateTime(2026, 7, 2),
      ]);

      expect(prediction, isNotNull);
      expect(prediction!.averageCycleLength, 28);
      expect(prediction.predictedNextPeriodStart, DateTime(2026, 7, 29));
      expect(prediction.estimatedOvulationDate, DateTime(2026, 7, 15));
      expect(prediction.isFallbackEstimate, isTrue);
    });

    test('classifies fertile and ovulation days', () {
      final prediction = CyclePrediction.fromBleedingDates([
        DateTime(2026, 7, 1),
      ])!;

      expect(
        prediction.typeFor(DateTime(2026, 7, 10)),
        FertilityDayType.fertile,
      );
      expect(
        prediction.typeFor(DateTime(2026, 7, 15)),
        FertilityDayType.ovulation,
      );
      expect(prediction.typeFor(DateTime(2026, 7, 16)), isNull);
    });
  });
}
