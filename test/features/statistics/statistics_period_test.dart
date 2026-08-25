import 'package:flutter_test/flutter_test.dart';
import 'package:traintracker/features/statistics/domain/statistics_period.dart';

void main() {
  group('StatisticsPeriod.containing', () {
    test('week starts on Monday regardless of the anchor weekday', () {
      // Thursday, 2026-01-08.
      final period = StatisticsPeriod.containing(
        StatisticsPeriodType.week,
        DateTime(2026, 1, 8),
      );
      expect(period.start, DateTime(2026, 1, 5)); // Monday
      expect(period.end, DateTime(2026, 1, 12)); // next Monday
    });

    test('week anchored on a Monday starts on itself', () {
      final period = StatisticsPeriod.containing(
        StatisticsPeriodType.week,
        DateTime(2026, 1, 5),
      );
      expect(period.start, DateTime(2026, 1, 5));
    });

    test('month spans the full calendar month', () {
      final period = StatisticsPeriod.containing(
        StatisticsPeriodType.month,
        DateTime(2026, 2, 17),
      );
      expect(period.start, DateTime(2026, 2, 1));
      expect(period.end, DateTime(2026, 3, 1));
    });

    test('year spans the full calendar year', () {
      final period = StatisticsPeriod.containing(
        StatisticsPeriodType.year,
        DateTime(2026, 6, 1),
      );
      expect(period.start, DateTime(2026, 1, 1));
      expect(period.end, DateTime(2027, 1, 1));
    });

    test('day spans exactly one calendar day', () {
      final period = StatisticsPeriod.containing(
        StatisticsPeriodType.day,
        DateTime(2026, 6, 1, 14, 30),
      );
      expect(period.start, DateTime(2026, 6, 1));
      expect(period.end, DateTime(2026, 6, 2));
    });
  });

  group('shifted', () {
    test('month rolls over the year boundary', () {
      final december = StatisticsPeriod.containing(
        StatisticsPeriodType.month,
        DateTime(2026, 12, 1),
      );
      final january = december.shifted(1);
      expect(january.start, DateTime(2027, 1, 1));
      expect(january.end, DateTime(2027, 2, 1));
    });

    test('week shifts by exactly 7 days', () {
      final week = StatisticsPeriod.containing(
        StatisticsPeriodType.week,
        DateTime(2026, 1, 5),
      );
      final previous = week.shifted(-1);
      expect(previous.start, DateTime(2025, 12, 29));
      expect(previous.end, DateTime(2026, 1, 5));
    });
  });
}
