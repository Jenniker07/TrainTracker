import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/journey/journey_providers.dart';
import 'active_journey_providers.dart';

/// Auto-completes the active journey once its last leg's arrival time
/// has passed. Spec 4.4 rules out automatic GPS-based tracking, but a
/// pure time-based "the trip is over" check never touches position, so
/// it stays well within that boundary — there is simply no "Fahrt
/// beenden" button to press.
///
/// Runs on a 30s timer for as long as this provider has a listener —
/// wired from `AppShell`, so it's alive whenever the app is in the
/// foreground. There is no background service (deferred, spec 10:
/// aggressive Android background-kill), so a journey whose arrival
/// passed while the app was closed completes the next time the app is
/// opened, not necessarily the instant it ends.
class ActiveJourneyAutoCompleter extends Notifier<void> {
  Timer? _timer;

  @override
  void build() {
    ref.onDispose(() => _timer?.cancel());
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _check());
    _check();
  }

  Future<void> _check() async {
    final journey = ref.read(activeJourneyProvider).value;
    if (journey == null) return;
    final legs = ref.read(activeJourneyLegsProvider).value;
    if (legs == null || legs.isEmpty) return;
    final lastLeg = legs.last;
    final arrival = lastLeg.actualArrival ?? lastLeg.scheduledArrival;
    if (DateTime.now().isBefore(arrival)) return;
    await ref.read(journeyRepositoryProvider).completeActiveJourney(actualArrival: arrival);
  }
}

final activeJourneyAutoCompleterProvider =
    NotifierProvider<ActiveJourneyAutoCompleter, void>(
  ActiveJourneyAutoCompleter.new,
);
