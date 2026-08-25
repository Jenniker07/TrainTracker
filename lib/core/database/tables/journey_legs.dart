import 'package:drift/drift.dart';

import 'journeys.dart';

enum JourneyLegRole { baseline, actual }

enum LegInterruptionClassification { forced, voluntary }

/// One leg of a [Journeys] entry (spec section 5: "Pro Abschnitt werden
/// vier Rohwerte gespeichert, sekundengenau: Soll-Abfahrt, Ist-Abfahrt,
/// Soll-Ankunft, Ist-Ankunft"). Baseline rows are frozen at journey
/// start/backfill and never overwritten; actual rows carry
/// realtime-refreshed times while the journey is active.
class JourneyLegs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get journeyId =>
      text().references(Journeys, #id, onDelete: KeyAction.cascade)();

  TextColumn get role => textEnum<JourneyLegRole>()();

  /// Position within the journey, 0-based, shared between the baseline
  /// and actual rows of the same leg.
  IntColumn get sequence => integer()();

  /// The MOTIS `Mode.apiName` wire value (`mode.dart`).
  TextColumn get mode => text()();

  TextColumn get fromStopId => text().nullable()();
  TextColumn get fromName => text()();
  RealColumn get fromLat => real()();
  RealColumn get fromLon => real()();
  TextColumn get fromScheduledTrack => text().nullable()();
  TextColumn get fromActualTrack => text().nullable()();

  TextColumn get toStopId => text().nullable()();
  TextColumn get toName => text()();
  RealColumn get toLat => real()();
  RealColumn get toLon => real()();
  TextColumn get toScheduledTrack => text().nullable()();
  TextColumn get toActualTrack => text().nullable()();

  DateTimeColumn get scheduledDeparture => dateTime()();
  DateTimeColumn get actualDeparture => dateTime().nullable()();
  DateTimeColumn get scheduledArrival => dateTime()();
  DateTimeColumn get actualArrival => dateTime().nullable()();

  TextColumn get routeShortName => text().nullable()();
  TextColumn get tripShortName => text().nullable()();
  TextColumn get displayName => text().nullable()();
  TextColumn get headsign => text().nullable()();

  BoolColumn get cancelled => boolean().nullable()();

  /// The [TrafficCategory] name (`traffic_category.dart`) at capture
  /// time, frozen — later changes to the category/mode mapping never
  /// retroactively change historical statistics.
  TextColumn get trafficCategory => text().nullable()();

  /// Populated once by map-matching at journey completion (spec 4.5).
  RealColumn get distanceMeters => real().nullable()();
  TextColumn get legPolyline => text().nullable()();

  /// Set only on an actual leg immediately following a detected gap
  /// against the baseline plan (see `delay_calculation.dart`).
  TextColumn get interruptionClassification =>
      textEnum<LegInterruptionClassification>().nullable()();
}
