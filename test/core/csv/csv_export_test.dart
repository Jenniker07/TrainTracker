import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:traintracker/core/csv/csv_export_row.dart';
import 'package:traintracker/core/csv/csv_exporter.dart';
import 'package:traintracker/core/database/app_database.dart';
import 'package:traintracker/core/journey/journey_with_legs.dart';

Journey _journey({
  bool hasRealtimeData = true,
  DateTime? actualArrival,
}) {
  final baselineDeparture = DateTime(2026, 1, 1, 10);
  final baselineArrival = DateTime(2026, 1, 1, 11, 30);
  return Journey(
    id: 'j1',
    status: JourneyStatus.completed,
    createdAt: baselineDeparture,
    baselineDeparture: baselineDeparture,
    baselineArrival: baselineArrival,
    actualArrival: actualArrival ?? baselineArrival.add(const Duration(minutes: 4)),
    hasRealtimeData: hasRealtimeData,
    originStopId: 'a',
    originName: 'Zürich HB',
    destinationStopId: 'b',
    destinationName: 'Bern',
    journeyDate: '2026-01-01',
    alarmFired: false,
  );
}

JourneyLeg _leg({
  required DateTime departure,
  required DateTime arrival,
  String mode = 'LONG_DISTANCE',
  String? category = 'longDistance',
  double? distanceMeters = 120000,
  String? displayName = 'IC1',
}) {
  return JourneyLeg(
    id: 1,
    journeyId: 'j1',
    role: JourneyLegRole.actual,
    sequence: 0,
    mode: mode,
    fromName: 'Zürich HB',
    fromLat: 0,
    fromLon: 0,
    toName: 'Bern',
    toLat: 0,
    toLon: 0,
    scheduledDeparture: departure,
    actualDeparture: departure,
    scheduledArrival: arrival,
    actualArrival: arrival,
    trafficCategory: category,
    distanceMeters: distanceMeters,
    displayName: displayName,
  );
}

void main() {
  group('CsvExportRow.fromJourneyWithLegs', () {
    test('sums distance and joins line labels across transit legs only', () {
      final journey = _journey();
      final legs = [
        _leg(departure: DateTime(2026, 1, 1, 10), arrival: DateTime(2026, 1, 1, 10, 40)),
        _leg(
          mode: 'WALK',
          category: null,
          distanceMeters: 300,
          displayName: null,
          departure: DateTime(2026, 1, 1, 10, 40),
          arrival: DateTime(2026, 1, 1, 10, 45),
        ),
        _leg(
          departure: DateTime(2026, 1, 1, 10, 50),
          arrival: DateTime(2026, 1, 1, 11, 30),
          displayName: 'IC5',
        ),
      ];
      final row = CsvExportRow.fromJourneyWithLegs(JourneyWithLegs(journey, legs));

      expect(row.distanceKm, 240.0); // walk leg's 300m excluded
      expect(row.lines, 'IC1, IC5');
      expect(row.categories, 'longDistance');
      expect(row.delayMinutes, 4);
      expect(row.hasRealtimeData, isTrue);
    });

    test('delay is null-safe and never clamped at zero (credit shows negative)', () {
      final journey = _journey(actualArrival: DateTime(2026, 1, 1, 11, 25));
      final row = CsvExportRow.fromJourneyWithLegs(JourneyWithLegs(journey, const []));
      expect(row.delayMinutes, -5);
    });

    test('backfilled journeys keep hasRealtimeData false', () {
      final journey = _journey(hasRealtimeData: false);
      final row = CsvExportRow.fromJourneyWithLegs(JourneyWithLegs(journey, const []));
      expect(row.hasRealtimeData, isFalse);
    });
  });

  group('buildCsvBytes', () {
    test('starts with a UTF-8 BOM and uses semicolons', () {
      final journey = _journey();
      final row = CsvExportRow.fromJourneyWithLegs(JourneyWithLegs(journey, const []));
      final bytes = buildCsvBytes([row]);

      expect(bytes.take(3).toList(), [0xEF, 0xBB, 0xBF]);
      final text = utf8.decode(bytes.sublist(3));
      final lines = text.trim().split('\r\n');
      expect(lines.first.split(';'), CsvExportRow.header());
      expect(lines[1], contains('Zürich HB'));
      expect(lines[1], contains(';'));
    });

    test('an export with no journeys still has a header row', () {
      final bytes = buildCsvBytes(const []);
      final text = utf8.decode(bytes.sublist(3));
      expect(text.trim().split('\r\n'), hasLength(1));
    });
  });
}
