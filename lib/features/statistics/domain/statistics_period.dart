/// Zeitraum-Umschalter (spec 4.6): Tag, Woche, Monat, Jahr. Die Woche
/// beginnt am Montag.
enum StatisticsPeriodType { day, week, month, year }

const _weekdayNames = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];
const _monthNames = [
  'Januar', 'Februar', 'März', 'April', 'Mai', 'Juni',
  'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember',
];

/// A half-open date range `[start, end)` for one statistics period.
class StatisticsPeriod {
  const StatisticsPeriod({
    required this.type,
    required this.start,
    required this.end,
  });

  factory StatisticsPeriod.containing(StatisticsPeriodType type, DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return switch (type) {
      StatisticsPeriodType.day => StatisticsPeriod(
          type: type,
          start: day,
          end: day.add(const Duration(days: 1)),
        ),
      StatisticsPeriodType.week => () {
          final monday = day.subtract(Duration(days: day.weekday - DateTime.monday));
          return StatisticsPeriod(
            type: type,
            start: monday,
            end: monday.add(const Duration(days: 7)),
          );
        }(),
      StatisticsPeriodType.month => StatisticsPeriod(
          type: type,
          start: DateTime(date.year, date.month),
          end: DateTime(date.year, date.month + 1),
        ),
      StatisticsPeriodType.year => StatisticsPeriod(
          type: type,
          start: DateTime(date.year),
          end: DateTime(date.year + 1),
        ),
    };
  }

  final StatisticsPeriodType type;
  final DateTime start;

  /// Exclusive.
  final DateTime end;

  StatisticsPeriod shifted(int steps) {
    return switch (type) {
      StatisticsPeriodType.day =>
        StatisticsPeriod.containing(type, start.add(Duration(days: steps))),
      StatisticsPeriodType.week =>
        StatisticsPeriod.containing(type, start.add(Duration(days: 7 * steps))),
      StatisticsPeriodType.month =>
        StatisticsPeriod.containing(type, DateTime(start.year, start.month + steps)),
      StatisticsPeriodType.year =>
        StatisticsPeriod.containing(type, DateTime(start.year + steps)),
    };
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.';

  String get label {
    return switch (type) {
      StatisticsPeriodType.day =>
        '${_weekdayNames[start.weekday - 1]}, ${_formatDate(start)}${start.year}',
      StatisticsPeriodType.week =>
        '${_formatDate(start)} – ${_formatDate(end.subtract(const Duration(days: 1)))}${end.subtract(const Duration(days: 1)).year}',
      StatisticsPeriodType.month => '${_monthNames[start.month - 1]} ${start.year}',
      StatisticsPeriodType.year => '${start.year}',
    };
  }
}
