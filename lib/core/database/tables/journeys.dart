import 'package:drift/drift.dart';

enum JourneyStatus { active, completed, abandoned, backfilled }

/// A journey as a frozen origin plan plus what was actually driven (spec
/// section 5). baselineDeparture/baselineArrival and the [JourneyLegs]
/// rows with role=baseline are frozen once at start/backfill and never
/// overwritten — required to compute Realverspätung (spec section 6).
class Journeys extends Table {
  TextColumn get id => text()();
  TextColumn get status => textEnum<JourneyStatus>()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get startedAt => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();

  DateTimeColumn get baselineDeparture => dateTime()();
  DateTimeColumn get baselineArrival => dateTime()();
  DateTimeColumn get actualArrival => dateTime().nullable()();

  /// False for backfilled journeys (spec 4.7) — excluded from delay
  /// statistics.
  BoolColumn get hasRealtimeData =>
      boolean().withDefault(const Constant(true))();

  /// Encoded polyline (see `polyline_codec.dart`), computed once at
  /// completion (spec 4.5), never recomputed on map view.
  TextColumn get matchedPolyline => text().nullable()();

  TextColumn get originStopId => text()();
  TextColumn get originName => text()();
  TextColumn get destinationStopId => text()();
  TextColumn get destinationName => text()();

  /// Local calendar date (yyyy-MM-dd) this journey ran on — lets Karte
  /// and Statistik filter by day/period without redoing timezone math per
  /// query.
  TextColumn get journeyDate => text()();

  /// The Transitous itinerary id this journey was started/backfilled
  /// from. A debugging aid only, never authoritative — baseline and
  /// actual legs are frozen independently in [JourneyLegs].
  TextColumn get sourceItineraryId => text().nullable()();

  /// Guards the Ausstiegs-Alarm (spec 4.4/4.8) from firing more than once.
  BoolColumn get alarmFired =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
