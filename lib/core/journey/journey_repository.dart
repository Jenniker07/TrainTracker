import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../features/connection_list/domain/traffic_category_mode_mapping.dart';
import '../database/app_database.dart';
import '../transitous/itinerary.dart';
import '../transitous/leg.dart' as transitous;
import 'polyline_codec.dart';

const _uuid = Uuid();

/// Persists and queries [Journey]s (spec section 5): the single active
/// journey (spec 4.4), completed logged journeys, and manually backfilled
/// ones (spec 4.7).
class JourneyRepository {
  JourneyRepository(this._db);

  final AppDatabase _db;

  Stream<Journey?> watchActiveJourney() {
    final query = _db.select(_db.journeys)
      ..where((t) => t.status.equalsValue(JourneyStatus.active));
    return query.watchSingleOrNull();
  }

  Future<Journey?> getActiveJourney() {
    final query = _db.select(_db.journeys)
      ..where((t) => t.status.equalsValue(JourneyStatus.active));
    return query.getSingleOrNull();
  }

  Stream<List<JourneyLeg>> watchLegsFor(String journeyId, JourneyLegRole role) {
    final query = _db.select(_db.journeyLegs)
      ..where((t) => t.journeyId.equals(journeyId) & t.role.equalsValue(role))
      ..orderBy([(t) => OrderingTerm.asc(t.sequence)]);
    return query.watch();
  }

  Future<List<JourneyLeg>> legsFor(String journeyId, JourneyLegRole role) {
    final query = _db.select(_db.journeyLegs)
      ..where((t) => t.journeyId.equals(journeyId) & t.role.equalsValue(role))
      ..orderBy([(t) => OrderingTerm.asc(t.sequence)]);
    return query.get();
  }

  /// Starts [itinerary] as the active journey, freezing it as the
  /// baseline. Any previously active journey is marked abandoned first —
  /// there can only ever be one active journey (spec 4.4): "Eine
  /// Verbindung kann gelöscht und eine neue hinzugefügt werden. Mehr
  /// nicht."
  Future<Journey> startJourney(Itinerary itinerary) {
    return _db.transaction(() async {
      await abandonActiveJourney();

      final id = _uuid.v4();
      final now = DateTime.now();
      final firstLeg = itinerary.legs.first;
      final lastLeg = itinerary.legs.last;

      await _db.into(_db.journeys).insert(JourneysCompanion.insert(
            id: id,
            status: JourneyStatus.active,
            createdAt: now,
            startedAt: Value(now),
            baselineDeparture: firstLeg.scheduledStartTime,
            baselineArrival: lastLeg.scheduledEndTime,
            originStopId: firstLeg.from.stopId ?? firstLeg.from.name,
            originName: firstLeg.from.name,
            destinationStopId: lastLeg.to.stopId ?? lastLeg.to.name,
            destinationName: lastLeg.to.name,
            journeyDate: _dateKey(firstLeg.scheduledStartTime),
            sourceItineraryId: Value(itinerary.id),
          ));

      await _insertLegs(id, itinerary.legs, JourneyLegRole.baseline);
      await _insertLegs(id, itinerary.legs, JourneyLegRole.actual);

      return (_db.select(_db.journeys)..where((t) => t.id.equals(id)))
          .getSingle();
    });
  }

  Future<void> abandonActiveJourney() {
    return (_db.update(_db.journeys)
          ..where((t) => t.status.equalsValue(JourneyStatus.active)))
        .write(const JourneysCompanion(status: Value(JourneyStatus.abandoned)));
  }

  Future<void> completeActiveJourney({required DateTime actualArrival}) async {
    final active = await getActiveJourney();
    if (active == null) return;
    await (_db.update(_db.journeys)..where((t) => t.id.equals(active.id)))
        .write(JourneysCompanion(
      status: const Value(JourneyStatus.completed),
      completedAt: Value(DateTime.now()),
      actualArrival: Value(actualArrival),
    ));
  }

  /// Logs a past journey (spec 4.7: "Fahrt nachtragen"). Backfilled
  /// journeys have no realtime data — actual equals scheduled — and are
  /// stored with [Journey.hasRealtimeData] false, so they're excluded
  /// from delay statistics while still counting for distance, travel
  /// time, and trip counts.
  Future<Journey> backfillJourney({
    required Itinerary itinerary,
    required DateTime drivenDate,
  }) {
    return _db.transaction(() async {
      final id = _uuid.v4();
      final now = DateTime.now();
      final firstLeg = itinerary.legs.first;
      final lastLeg = itinerary.legs.last;

      await _db.into(_db.journeys).insert(JourneysCompanion.insert(
            id: id,
            status: JourneyStatus.backfilled,
            createdAt: now,
            startedAt: Value(firstLeg.scheduledStartTime),
            completedAt: Value(now),
            baselineDeparture: firstLeg.scheduledStartTime,
            baselineArrival: lastLeg.scheduledEndTime,
            actualArrival: Value(lastLeg.scheduledEndTime),
            hasRealtimeData: const Value(false),
            originStopId: firstLeg.from.stopId ?? firstLeg.from.name,
            originName: firstLeg.from.name,
            destinationStopId: lastLeg.to.stopId ?? lastLeg.to.name,
            destinationName: lastLeg.to.name,
            journeyDate: _dateKey(drivenDate),
            sourceItineraryId: Value(itinerary.id),
          ));

      await _insertLegs(id, itinerary.legs, JourneyLegRole.baseline);
      await _insertLegs(id, itinerary.legs, JourneyLegRole.actual);

      return (_db.select(_db.journeys)..where((t) => t.id.equals(id)))
          .getSingle();
    });
  }

  /// Logged journeys (completed + backfilled) in `[from, to)`, most
  /// recent first. Used for CSV export (one-shot).
  Future<List<Journey>> listJourneys({DateTime? from, DateTime? to}) {
    return _journeysQuery(from: from, to: to).get();
  }

  /// Same as [listJourneys], but reactive — used by Statistik (spec 4.6)
  /// so it updates the moment a journey is completed or backfilled,
  /// without waiting for the period selector to change.
  Stream<List<Journey>> watchJourneys({DateTime? from, DateTime? to}) {
    return _journeysQuery(from: from, to: to).watch();
  }

  SimpleSelectStatement<$JourneysTable, Journey> _journeysQuery({
    DateTime? from,
    DateTime? to,
  }) {
    final query = _db.select(_db.journeys)
      ..where((t) =>
          t.status.equalsValue(JourneyStatus.completed) |
          t.status.equalsValue(JourneyStatus.backfilled));
    if (from != null) {
      query.where((t) => t.baselineDeparture.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      query.where((t) => t.baselineDeparture.isSmallerThanValue(to));
    }
    query.orderBy([(t) => OrderingTerm.desc(t.baselineDeparture)]);
    return query;
  }

  /// Logged journeys (completed + backfilled) that ran on [day] (spec
  /// 4.5: Karte shows exactly one day at a time).
  Stream<List<Journey>> journeysOnDate(DateTime day) {
    final key = _dateKey(day);
    final query = _db.select(_db.journeys)
      ..where((t) =>
          t.journeyDate.equals(key) &
          (t.status.equalsValue(JourneyStatus.completed) |
              t.status.equalsValue(JourneyStatus.backfilled)))
      ..orderBy([(t) => OrderingTerm.asc(t.baselineDeparture)]);
    return query.watch();
  }

  /// Applies a realtime refresh to one actual leg during an active
  /// journey (batch 2: live-refresh polling).
  Future<void> updateActualLegTimes(
    int legId, {
    DateTime? actualDeparture,
    DateTime? actualArrival,
    String? fromActualTrack,
    String? toActualTrack,
    bool? cancelled,
  }) {
    return (_db.update(_db.journeyLegs)..where((t) => t.id.equals(legId)))
        .write(JourneyLegsCompanion(
      actualDeparture: actualDeparture != null
          ? Value(actualDeparture)
          : const Value.absent(),
      actualArrival: actualArrival != null
          ? Value(actualArrival)
          : const Value.absent(),
      fromActualTrack: fromActualTrack != null
          ? Value(fromActualTrack)
          : const Value.absent(),
      toActualTrack:
          toActualTrack != null ? Value(toActualTrack) : const Value.absent(),
      cancelled: cancelled != null ? Value(cancelled) : const Value.absent(),
    ));
  }

  /// Stores the map-matching result (spec 4.5), computed once at journey
  /// completion.
  Future<void> setMatchedGeometry({
    required String journeyId,
    required String journeyPolyline,
    required Map<int, ({String legPolyline, double distanceMeters})> legGeometry,
  }) {
    return _db.transaction(() async {
      await (_db.update(_db.journeys)..where((t) => t.id.equals(journeyId)))
          .write(JourneysCompanion(matchedPolyline: Value(journeyPolyline)));
      for (final entry in legGeometry.entries) {
        await (_db.update(_db.journeyLegs)..where((t) => t.id.equals(entry.key)))
            .write(JourneyLegsCompanion(
          legPolyline: Value(entry.value.legPolyline),
          distanceMeters: Value(entry.value.distanceMeters),
        ));
      }
    });
  }

  Future<void> deleteJourney(String id) {
    return _db.transaction(() async {
      await (_db.delete(_db.journeyLegs)..where((t) => t.journeyId.equals(id)))
          .go();
      await (_db.delete(_db.journeys)..where((t) => t.id.equals(id))).go();
    });
  }

  Future<void> _insertLegs(
    String journeyId,
    List<transitous.Leg> legs,
    JourneyLegRole role,
  ) async {
    for (var i = 0; i < legs.length; i++) {
      final leg = legs[i];
      final geometry = _normalizeGeometry(leg.legGeometryPoints);
      await _db.into(_db.journeyLegs).insert(JourneyLegsCompanion.insert(
            journeyId: journeyId,
            role: role,
            sequence: i,
            mode: leg.mode.apiName,
            fromStopId: Value(leg.from.stopId),
            fromName: leg.from.name,
            fromLat: leg.from.lat,
            fromLon: leg.from.lon,
            fromScheduledTrack: Value(leg.from.scheduledTrack),
            fromActualTrack: Value(leg.from.track),
            toStopId: Value(leg.to.stopId),
            toName: leg.to.name,
            toLat: leg.to.lat,
            toLon: leg.to.lon,
            toScheduledTrack: Value(leg.to.scheduledTrack),
            toActualTrack: Value(leg.to.track),
            scheduledDeparture: leg.scheduledStartTime,
            actualDeparture: Value(leg.startTime),
            scheduledArrival: leg.scheduledEndTime,
            actualArrival: Value(leg.endTime),
            routeShortName: Value(leg.routeShortName),
            tripShortName: Value(leg.tripShortName),
            displayName: Value(leg.displayName),
            headsign: Value(leg.headsign),
            cancelled: Value(leg.cancelled),
            trafficCategory: Value(trafficCategoryForMode(leg.mode)?.name),
            legPolyline: Value(geometry.polyline),
            distanceMeters: Value(geometry.distanceMeters),
          ));
    }
  }

  /// Decodes MOTIS's `legGeometry.points` (precision 6) and re-encodes it
  /// at this codebase's standard precision 5, so every stored polyline
  /// uses one consistent precision regardless of source. Also derives
  /// the leg's real distance by summing the geometry's own hops (spec
  /// 4.6: "nicht Luftlinie") — MOTIS's geometry already follows the
  /// rail/road network, so no separate OSM-snapping step is needed when
  /// it's present.
  ({String? polyline, double? distanceMeters}) _normalizeGeometry(
    String? motisPoints,
  ) {
    if (motisPoints == null || motisPoints.isEmpty) {
      return (polyline: null, distanceMeters: null);
    }
    final points = decodePolyline(motisPoints, precision: 6);
    if (points.length < 2) return (polyline: null, distanceMeters: null);
    return (
      polyline: encodePolyline(points),
      distanceMeters: polylineLengthMeters(points),
    );
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
