import '../../../core/database/app_database.dart';

/// Adaptation of `connection_quality.dart`'s Anschluss-Ampel (spec
/// 4.2/4.4) for the active journey's live [JourneyLeg]s — a different
/// type from the search-time `Leg`, so the logic isn't shared directly.
enum ActiveJourneyQuality { comfortable, tight, atRisk }

/// The tightest transfer that hasn't happened yet, as of [now]. Null if
/// there is no upcoming transfer (single-leg trip, or already on the
/// last leg).
ActiveJourneyQuality? upcomingTransferQuality(List<JourneyLeg> legs, DateTime now) {
  Duration? minBuffer;
  for (var i = 0; i < legs.length - 1; i++) {
    final departure = legs[i + 1].actualDeparture ?? legs[i + 1].scheduledDeparture;
    if (departure.isBefore(now)) continue;
    final arrival = legs[i].actualArrival ?? legs[i].scheduledArrival;
    final buffer = departure.difference(arrival);
    if (minBuffer == null || buffer < minBuffer) minBuffer = buffer;
  }
  if (minBuffer == null) return null;
  if (minBuffer < const Duration(minutes: 3)) return ActiveJourneyQuality.atRisk;
  if (minBuffer < const Duration(minutes: 7)) return ActiveJourneyQuality.tight;
  return ActiveJourneyQuality.comfortable;
}
