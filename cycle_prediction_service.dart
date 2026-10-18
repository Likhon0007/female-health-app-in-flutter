import '../models/cycle_model.dart';

class CyclePrediction {
  final DateTime? nextPeriod;
  final DateTime? ovulation;
  final DateTime? fertileStart;
  final DateTime? fertileEnd;
  final int cycleLength;

  CyclePrediction({
    required this.nextPeriod,
    required this.ovulation,
    required this.fertileStart,
    required this.fertileEnd,
    required this.cycleLength,
  });
}

class CyclePredictionService {
  CyclePrediction calculate(
      List<CycleModel> cycles,
      ) {
    if (cycles.isEmpty) {
      return CyclePrediction(
        nextPeriod: null,
        ovulation: null,
        fertileStart: null,
        fertileEnd: null,
        cycleLength: 28,
      );
    }

    // Sort oldest → newest
    final sortedCycles =
    List<CycleModel>.from(cycles)
      ..sort(
            (a, b) => a.startDate.compareTo(
          b.startDate,
        ),
      );

    int cycleLength = 28;

    if (sortedCycles.length >= 2) {
      final differences = <int>[];

      for (int i = 1;
      i < sortedCycles.length;
      i++) {
        final difference =
            sortedCycles[i]
                .startDate
                .difference(
              sortedCycles[i - 1].startDate,
            )
                .inDays;

        // Ignore obviously invalid values.
        if (difference >= 21 &&
            difference <= 45) {
          differences.add(difference);
        }
      }

      if (differences.isNotEmpty) {
        final total = differences.reduce(
              (a, b) => a + b,
        );

        cycleLength =
            (total / differences.length)
                .round();
      }
    }

    final latestCycle = sortedCycles.last;

    final nextPeriod = DateTime(
      latestCycle.startDate.year,
      latestCycle.startDate.month,
      latestCycle.startDate.day,
    ).add(
      Duration(days: cycleLength),
    );

    // Approximate ovulation:
    // commonly estimated about 14 days before
    // the next period.
    final ovulation = nextPeriod.subtract(
      const Duration(days: 14),
    );

    // Estimated fertile window.
    final fertileStart = ovulation.subtract(
      const Duration(days: 5),
    );

    final fertileEnd = ovulation.add(
      const Duration(days: 1),
    );

    return CyclePrediction(
      nextPeriod: nextPeriod,
      ovulation: ovulation,
      fertileStart: fertileStart,
      fertileEnd: fertileEnd,
      cycleLength: cycleLength,
    );
  }
}