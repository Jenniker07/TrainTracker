import 'package:flutter_test/flutter_test.dart';
import 'package:traintracker/core/database/app_database.dart';
import 'package:traintracker/core/journey/journey_with_legs.dart';
import 'package:traintracker/features/statistics/domain/statistics_aggregator.dart';

Journey _journey({
  required String id,
  required DateTime baselineArrival,
  required DateTime actualArrival,
  bool hasRealtimeData = true,
}) {
  final baselineDeparture = baselineArrival.subtract(const Duration(hours: 1));
  return Journey(
    id: id,
    status: JourneyStatus.completed,
    createdAt: baselineDeparture,
    baselineDeparture: baselineDeparture,
    baselineArrival: baselineArrival,
    actualArrival: actualArrival,
    hasRealtimeData: hasRealtimeData,
    originStopId: 'A',
    originName: 'A',
    destinationStopId: 'B',
    destinationName: 'B',
    journeyDate: '2026-01-01',
    alarmFired: false,
  );
}

JourneyLeg _leg({
  required String journeyId,
  required int id,
  required String mode,
  required DateTime departure,
  required DateTime arrival,
  double? distanceMeters,
  String? trafficCategory,
  bool? cancelled,
}) {
  return JourneyLeg(
    id: id,
    journeyId: journeyId,
    role: JourneyLegRole.actual,
    sequence: 0,
    mode: mode,
    fromName: 'A',
    fromLat: 0,
    fromLon: 0,
    toName: 'B',
    toLat: 0,
    toLon: 0,
    scheduledDeparture: departure,
    actualDeparture: departure,
    scheduledArrival: arrival,
    actualArrival: arrival,
    distanceMeters: distanceMeters,
    trafficCategory: trafficCategory,
    cancelled: cancelled,
  );
}

void main() {
  test('excludes walking legs from distance, time, and leg count', () {
    final journey = _journey(
      id: 'j1',
      baselineArrival: DateTime(2026, 1, 1, 11),
      actualArrival: DateTime(2026, 1, 1, 11),
    );
    final legs = [
      _leg(
        journeyId: 'j1',
        id: 1,
        mode: 'REGIONAL_RAIL',
        departure: DateTime(2026, 1, 1, 10),
        arrival: DateTime(2026, 1, 1, 10, 30),
        distanceMeters: 20000,
        trafficCategory: 'regional',
      ),
      _leg(
        journeyId: 'j1',
        id: 2,
        mode: 'WALK',
        departure: DateTime(2026, 1, 1, 10, 30),
        arrival: DateTime(2026, 1, 1, 10, 35),
        distanceMeters: 400,
      ),
    ];

    final summary = aggregateStatistics([JourneyWithLegs(journey, legs)]);

    expect(summary.transitLegCount, 1);
    expect(summary.totalDistanceMeters, 20000);
    expect(summary.totalTravelTime, const Duration(minutes: 30));
    expect(summary.byCategory['regional']?.legCount, 1);
  });

  test('excludes backfilled (no-realtime) journeys from delay statistics', () {
    final backfilled = _journey(
      id: 'j1',
      baselineArrival: DateTime(2026, 1, 1, 11),
      actualArrival: DateTime(2026, 1, 1, 11, 20),
      hasRealtimeData: false,
    );
    final withRealtime = _journey(
      id: 'j2',
      baselineArrival: DateTime(2026, 1, 1, 15),
      actualArrival: DateTime(2026, 1, 1, 15, 5),
    );

    final summary = aggregateStatistics([
      JourneyWithLegs(backfilled, const []),
      JourneyWithLegs(withRealtime, const []),
    ]);

    expect(summary.tripCount, 2);
    expect(summary.cumulativeRealDelay, const Duration(minutes: 5));
    expect(summary.officiallyOnTimeCount + summary.officiallyDelayedCount, 1);
  });

  test('average speed is zero (not NaN or infinite) with no travel time', () {
    final summary = aggregateStatistics(const []);
    expect(summary.averageSpeedKmh, 0);
  });

  test('officiallyOnTimeRatio is null when nothing has been evaluated', () {
    final summary = aggregateStatistics(const []);
    expect(summary.officiallyOnTimeRatio, isNull);
  });
}
