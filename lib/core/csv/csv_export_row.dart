import '../journey/delay_calculation.dart';
import '../journey/journey_leg_mode.dart';
import '../journey/journey_with_legs.dart';

/// One row of the CSV export (spec 4.8), mapped from a logged
/// [JourneyWithLegs]. Column set as confirmed with the project owner:
/// Datum, Von, Bis, Abfahrt/Ankunft (Soll+Ist), Verspätung,
/// Zugnummern/Linien, Kategorie, gefahrene Kilometer, hasRealtimeData.
class CsvExportRow {
  const CsvExportRow({
    required this.date,
    required this.origin,
    required this.destination,
    required this.scheduledDeparture,
    required this.actualDeparture,
    required this.scheduledArrival,
    required this.actualArrival,
    required this.delayMinutes,
    required this.lines,
    required this.categories,
    required this.distanceKm,
    required this.hasRealtimeData,
  });

  factory CsvExportRow.fromJourneyWithLegs(JourneyWithLegs entry) {
    final journey = entry.journey;
    final transitLegs = entry.legs.where(isTransitJourneyLeg).toList();

    final lines = transitLegs
        .map((leg) => (leg.displayName != null && leg.displayName!.isNotEmpty)
            ? leg.displayName!
            : (leg.routeShortName ?? leg.tripShortName ?? '?'))
        .toSet()
        .join(', ');
    final categories = transitLegs
        .map((leg) => leg.trafficCategory)
        .whereType<String>()
        .toSet()
        .join(', ');
    final distanceKm =
        transitLegs.fold<double>(0, (sum, leg) => sum + (leg.distanceMeters ?? 0)) / 1000;

    final actualDeparture = transitLegs.isNotEmpty
        ? (transitLegs.first.actualDeparture ?? transitLegs.first.scheduledDeparture)
        : journey.baselineDeparture;
    final delay = realDelay(journey);

    return CsvExportRow(
      date: journey.journeyDate,
      origin: journey.originName,
      destination: journey.destinationName,
      scheduledDeparture: journey.baselineDeparture,
      actualDeparture: actualDeparture,
      scheduledArrival: journey.baselineArrival,
      actualArrival: journey.actualArrival ?? journey.baselineArrival,
      delayMinutes: delay != null ? (delay.inSeconds / 60).round() : null,
      lines: lines,
      categories: categories,
      distanceKm: distanceKm,
      hasRealtimeData: journey.hasRealtimeData,
    );
  }

  final String date;
  final String origin;
  final String destination;
  final DateTime scheduledDeparture;
  final DateTime actualDeparture;
  final DateTime scheduledArrival;
  final DateTime actualArrival;

  /// Null while the journey has no actual arrival yet — shouldn't occur
  /// for logged (completed/backfilled) journeys, but stays honest if it
  /// somehow does. Never clamped at zero (spec 6): a negative value is a
  /// credit (early arrival).
  final int? delayMinutes;

  final String lines;
  final String categories;
  final double distanceKm;
  final bool hasRealtimeData;

  static List<String> header() => const [
        'Datum',
        'Von',
        'Bis',
        'Soll-Abfahrt',
        'Ist-Abfahrt',
        'Soll-Ankunft',
        'Ist-Ankunft',
        'Verspätung (min)',
        'Zugnummern/Linien',
        'Kategorie',
        'Gefahrene Kilometer',
        'Echtzeitdaten',
      ];

  List<String> toRow() {
    String time(DateTime dt) {
      final local = dt.toLocal();
      String two(int n) => n.toString().padLeft(2, '0');
      return '${two(local.hour)}:${two(local.minute)}:${two(local.second)}';
    }

    return [
      date,
      origin,
      destination,
      time(scheduledDeparture),
      time(actualDeparture),
      time(scheduledArrival),
      time(actualArrival),
      delayMinutes?.toString() ?? '',
      lines,
      categories,
      distanceKm.toStringAsFixed(1),
      hasRealtimeData ? 'ja' : 'nein',
    ];
  }
}
