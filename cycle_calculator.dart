class CycleCalculator {
  // Estimate next period
  static DateTime nextPeriod({
    required DateTime startDate,
    int cycleLength = 28,
  }) {
    return DateTime(
      startDate.year,
      startDate.month,
      startDate.day + cycleLength,
    );
  }

  // Estimated ovulation
  static DateTime ovulationDate({
    required DateTime startDate,
    int cycleLength = 28,
  }) {
    return DateTime(
      startDate.year,
      startDate.month,
      startDate.day + cycleLength - 14,
    );
  }

  // Estimated fertile window
  static List<DateTime> fertileWindow({
    required DateTime startDate,
    int cycleLength = 28,
  }) {
    final ovulation = ovulationDate(
      startDate: startDate,
      cycleLength: cycleLength,
    );

    return List.generate(
      7,
          (index) => DateTime(
        ovulation.year,
        ovulation.month,
        ovulation.day - 5 + index,
      ),
    );
  }
}