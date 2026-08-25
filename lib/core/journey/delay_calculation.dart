import '../database/app_database.dart';

/// Real delay (spec section 6): `actualArrival − baselineArrival`. Never
/// clamped at zero — early arrivals surface as a negative duration
/// (Gutschrift). Null while the journey has no [Journey.actualArrival]
/// yet (i.e. still active).
Duration? realDelay(Journey journey) {
  final actualArrival = journey.actualArrival;
  if (actualArrival == null) return null;
  return actualArrival.difference(journey.baselineArrival);
}

/// The official punctuality definition (spec section 6): a delay under 3
/// minutes counts as on-time. Kept alongside [realDelay] as a secondary,
/// comparison-only statistic.
bool isOfficiallyOnTime(Duration delay) => delay.inSeconds < 180;

/// Per-leg departure delay of an actual [JourneyLeg], mirroring
/// `Leg.departureDelay` (`core/transitous/leg.dart`).
Duration? legDepartureDelay(JourneyLeg leg) {
  final actual = leg.actualDeparture;
  if (actual == null) return null;
  return actual.difference(leg.scheduledDeparture);
}

/// Per-leg arrival delay of an actual [JourneyLeg], mirroring
/// `Leg.arrivalDelay` (`core/transitous/leg.dart`).
Duration? legArrivalDelay(JourneyLeg leg) {
  final actual = leg.actualArrival;
  if (actual == null) return null;
  return actual.difference(leg.scheduledArrival);
}

/// Classifies a gap between [endingLeg] (the last actual leg completed
/// before the gap) and [nextPlannedLeg] (what the baseline plan expected
/// to follow), per spec section 6:
///
/// - Ist-Ankunft after the connection's Soll-Abfahrt → forced.
/// - Connection was reachable but not used → voluntary, excluded from
///   the delay balance.
///
/// Only meaningful once a gap is already known to exist between the
/// actual leg chain and the baseline plan — spec 4.4 explicitly rules
/// out automatic GPS-based tracking ("kein automatisches Tracking"), so
/// nothing detects such a gap on its own. A gap can currently only enter
/// the data through an explicit delete-and-restart of the active journey
/// or a manual edit of a backfilled journey; callers must locate the gap
/// themselves before invoking this.
///
/// [transferBuffer] is the station's official minimum transfer time plus
/// the configured [TransferSpeed] surcharge (spec 4.8). NEEDS-INPUT: the
/// station's official minimum transfer time is not currently exposed by
/// the Transitous client (`core/transitous/`) — verify whether MOTIS
/// exposes it before relying on more than the surcharge alone.
LegInterruptionClassification classifyInterruption({
  required JourneyLeg endingLeg,
  required JourneyLeg nextPlannedLeg,
  required Duration transferBuffer,
}) {
  final arrival = endingLeg.actualArrival ?? endingLeg.scheduledArrival;
  final reachable =
      !arrival.add(transferBuffer).isAfter(nextPlannedLeg.scheduledDeparture);
  return reachable
      ? LegInterruptionClassification.voluntary
      : LegInterruptionClassification.forced;
}
