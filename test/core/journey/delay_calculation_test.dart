import 'package:flutter_test/flutter_test.dart';
import 'package:traintracker/core/database/app_database.dart';
import 'package:traintracker/core/journey/delay_calculation.dart';

Journey _journey({
  required DateTime baselineArrival,
  DateTime? actualArrival,
}) {
  final baselineDeparture = baselineArrival.subtract(const Duration(hours: 1));
  return Journey(
    id: 'j1',
    status: JourneyStatus.completed,
    createdAt: baselineDeparture,
    baselineDeparture: baselineDeparture,
    baselineArrival: baselineArrival,
    actualArrival: actualArrival,
    hasRealtimeData: true,
    originStopId: 'A',
    originName: 'A',
    destinationStopId: 'B',
    destinationName: 'B',
    journeyDate: '2026-01-01',
    alarmFired: false,
  );
}

JourneyLeg _leg({
  required DateTime scheduledDeparture,
  required DateTime scheduledArrival,
  DateTime? actualDeparture,
  DateTime? actualArrival,
}) {
  return JourneyLeg(
    id: 1,
    journeyId: 'j1',
    role: JourneyLegRole.actual,
    sequence: 0,
    mode: 'REGIONAL_RAIL',
    fromName: 'A',
    fromLat: 0,
    fromLon: 0,
    toName: 'B',
    toLat: 0,
    toLon: 0,
    scheduledDeparture: scheduledDeparture,
    actualDeparture: actualDeparture,
    scheduledArrival: scheduledArrival,
    actualArrival: actualArrival,
  );
}

void main() {
  group('realDelay', () {
    test('is null while the journey has no actual arrival yet', () {
      final journey = _journey(baselineArrival: DateTime(2026, 1, 1, 10));
      expect(realDelay(journey), isNull);
    });

    test('is positive when the journey arrives late', () {
      final journey = _journey(
        baselineArrival: DateTime(2026, 1, 1, 10),
        actualArrival: DateTime(2026, 1, 1, 10, 12),
      );
      expect(realDelay(journey), const Duration(minutes: 12));
    });

    test('is negative (a credit) when the journey arrives early, not clamped at zero', () {
      final journey = _journey(
        baselineArrival: DateTime(2026, 1, 1, 10),
        actualArrival: DateTime(2026, 1, 1, 9, 55),
      );
      expect(realDelay(journey), const Duration(minutes: -5));
    });
  });

  group('isOfficiallyOnTime', () {
    test('true for delays under 3 minutes', () {
      expect(isOfficiallyOnTime(const Duration(minutes: 2, seconds: 59)), isTrue);
    });

    test('false at exactly 3 minutes', () {
      expect(isOfficiallyOnTime(const Duration(minutes: 3)), isFalse);
    });

    test('true for early arrivals', () {
      expect(isOfficiallyOnTime(const Duration(minutes: -10)), isTrue);
    });
  });

  group('legDepartureDelay / legArrivalDelay', () {
    test('null while the leg has no actual times yet', () {
      final leg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10),
        scheduledArrival: DateTime(2026, 1, 1, 10, 30),
      );
      expect(legDepartureDelay(leg), isNull);
      expect(legArrivalDelay(leg), isNull);
    });

    test('computed once actual times are known', () {
      final leg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10),
        scheduledArrival: DateTime(2026, 1, 1, 10, 30),
        actualDeparture: DateTime(2026, 1, 1, 10, 3),
        actualArrival: DateTime(2026, 1, 1, 10, 34),
      );
      expect(legDepartureDelay(leg), const Duration(minutes: 3));
      expect(legArrivalDelay(leg), const Duration(minutes: 4));
    });
  });

  group('classifyInterruption', () {
    test('forced when the actual arrival is after the connection already left', () {
      final endingLeg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10),
        scheduledArrival: DateTime(2026, 1, 1, 10, 30),
        actualArrival: DateTime(2026, 1, 1, 10, 40),
      );
      final nextPlannedLeg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10, 35),
        scheduledArrival: DateTime(2026, 1, 1, 11),
      );
      final result = classifyInterruption(
        endingLeg: endingLeg,
        nextPlannedLeg: nextPlannedLeg,
        transferBuffer: const Duration(minutes: 2),
      );
      expect(result, LegInterruptionClassification.forced);
    });

    test('voluntary when the connection was reachable within the transfer buffer', () {
      final endingLeg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10),
        scheduledArrival: DateTime(2026, 1, 1, 10, 30),
        actualArrival: DateTime(2026, 1, 1, 10, 30),
      );
      final nextPlannedLeg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10, 35),
        scheduledArrival: DateTime(2026, 1, 1, 11),
      );
      final result = classifyInterruption(
        endingLeg: endingLeg,
        nextPlannedLeg: nextPlannedLeg,
        transferBuffer: const Duration(minutes: 2),
      );
      expect(result, LegInterruptionClassification.voluntary);
    });

    test('forced when arrival plus transfer buffer exceeds the connection departure', () {
      final endingLeg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10),
        scheduledArrival: DateTime(2026, 1, 1, 10, 30),
        actualArrival: DateTime(2026, 1, 1, 10, 34),
      );
      final nextPlannedLeg = _leg(
        scheduledDeparture: DateTime(2026, 1, 1, 10, 35),
        scheduledArrival: DateTime(2026, 1, 1, 11),
      );
      final result = classifyInterruption(
        endingLeg: endingLeg,
        nextPlannedLeg: nextPlannedLeg,
        transferBuffer: const Duration(minutes: 2),
      );
      expect(result, LegInterruptionClassification.forced);
    });
  });
}
