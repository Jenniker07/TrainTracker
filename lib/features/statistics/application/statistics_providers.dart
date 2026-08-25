import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/journey/journey_providers.dart';
import '../../../core/journey/journey_with_legs.dart';
import '../domain/statistics_aggregator.dart';
import '../domain/statistics_period.dart';
import '../domain/statistics_summary.dart';

class StatisticsPeriodController extends Notifier<StatisticsPeriod> {
  @override
  StatisticsPeriod build() =>
      StatisticsPeriod.containing(StatisticsPeriodType.week, DateTime.now());

  void setType(StatisticsPeriodType type) =>
      state = StatisticsPeriod.containing(type, DateTime.now());

  void shift(int steps) => state = state.shifted(steps);
}

final statisticsPeriodProvider =
    NotifierProvider<StatisticsPeriodController, StatisticsPeriod>(
  StatisticsPeriodController.new,
);

/// Reactive — recomputes the moment a journey is completed, backfilled,
/// abandoned, or deleted (spec 4.6), not just when the period changes.
final statisticsSummaryProvider = StreamProvider<StatisticsSummary>((ref) async* {
  final period = ref.watch(statisticsPeriodProvider);
  final repo = ref.watch(journeyRepositoryProvider);
  await for (final journeys in repo.watchJourneys(from: period.start, to: period.end)) {
    final entries = <JourneyWithLegs>[];
    for (final journey in journeys) {
      final legs = await repo.legsFor(journey.id, JourneyLegRole.actual);
      entries.add(JourneyWithLegs(journey, legs));
    }
    yield aggregateStatistics(entries);
  }
});
