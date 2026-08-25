import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/journey/journey_providers.dart';

/// The single active journey (spec 4.4), or null if none is running.
/// Backed by a Drift `.watch()` query, so it survives app restart and
/// updates reactively as `JourneyRepository` mutates it.
final activeJourneyProvider = StreamProvider<Journey?>((ref) {
  return ref.watch(journeyRepositoryProvider).watchActiveJourney();
});

/// The actual legs of the active journey, in order. Empty while no
/// journey is active.
final activeJourneyLegsProvider = StreamProvider<List<JourneyLeg>>((ref) {
  final journey = ref.watch(activeJourneyProvider).value;
  if (journey == null) return Stream.value(const <JourneyLeg>[]);
  return ref
      .watch(journeyRepositoryProvider)
      .watchLegsFor(journey.id, JourneyLegRole.actual);
});
