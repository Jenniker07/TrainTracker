import '../database/app_database.dart';
import '../transitous/mode.dart';

/// Whether [leg]'s stored MOTIS mode counts as transit, mirroring
/// `Leg.isTransit` (`core/transitous/leg.dart`) for the persisted
/// [JourneyLeg] — [JourneyLeg] rows include every leg of the itinerary
/// (walk legs too), so UI and statistics code needs this to skip them
/// consistently with how the search-time `Leg` list already does.
bool isTransitJourneyLeg(JourneyLeg leg) {
  final mode = Mode.fromJson(leg.mode);
  if (mode == null) return true;
  return mode != Mode.walk &&
      mode != Mode.bike &&
      mode != Mode.car &&
      mode != Mode.rental;
}
