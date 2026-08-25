import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:traintracker/core/database/app_database.dart';
import 'package:traintracker/core/journey/journey_repository.dart';
import 'package:traintracker/core/transitous/itinerary.dart';

/// Verifies against a real, captured MOTIS `/v6/plan` response
/// (Zürich HB → Bern) that starting a journey extracts `legGeometry`
/// into a real, rail-following distance and polyline — not a straight
/// line between the endpoints (spec 4.6: "nicht Luftlinie").
void main() {
  test('startJourney derives distance and polyline from MOTIS legGeometry', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = JourneyRepository(db);

    final fixture = File('test/fixtures/motis_plan_zurich_bern.json').readAsStringSync();
    final json = jsonDecode(fixture) as Map<String, dynamic>;
    final itinerary = Itinerary.fromJson(
      (json['itineraries'] as List<dynamic>).first as Map<String, dynamic>,
    );

    // The fixture does carry legGeometry — if this ever stops being true
    // (fixture regenerated without it), the rest of the test would pass
    // vacuously, so assert it explicitly first.
    expect(itinerary.legs.first.legGeometryPoints, isNotNull);

    final journey = await repo.startJourney(itinerary);
    final legs = await repo.legsFor(journey.id, JourneyLegRole.actual);

    final firstLeg = legs.first;
    expect(firstLeg.legPolyline, isNotNull);
    expect(firstLeg.distanceMeters, isNotNull);

    // Zürich HB – Bern by rail is roughly 120–130 km; a straight-line
    // beeline is ~95 km, so this also confirms it's not just the
    // haversine distance between the two endpoints.
    expect(firstLeg.distanceMeters, greaterThan(100000));
    expect(firstLeg.distanceMeters, lessThan(160000));
  });
}
