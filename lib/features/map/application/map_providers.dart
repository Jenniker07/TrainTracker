import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/journey/journey_providers.dart';
import '../../../core/journey/journey_with_legs.dart';

/// The single day the Karte currently shows (spec 4.5: "Es wird immer
/// genau ein Tag angezeigt, keine Zeiträume").
class SelectedMapDateController extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void shift(int days) => state = state.add(Duration(days: days));

  void setToday() {
    final now = DateTime.now();
    state = DateTime(now.year, now.month, now.day);
  }
}

final selectedMapDateProvider =
    NotifierProvider<SelectedMapDateController, DateTime>(
  SelectedMapDateController.new,
);

/// Logged journeys (completed + backfilled) on [selectedMapDateProvider],
/// with their actual legs — the input for drawing the day's routes.
final mapJourneysProvider = StreamProvider<List<JourneyWithLegs>>((ref) async* {
  final date = ref.watch(selectedMapDateProvider);
  final repo = ref.watch(journeyRepositoryProvider);
  await for (final journeys in repo.journeysOnDate(date)) {
    final entries = <JourneyWithLegs>[];
    for (final journey in journeys) {
      final legs = await repo.legsFor(journey.id, JourneyLegRole.actual);
      entries.add(JourneyWithLegs(journey, legs));
    }
    yield entries;
  }
});
