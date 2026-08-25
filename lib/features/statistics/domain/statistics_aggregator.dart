import '../../../core/journey/delay_calculation.dart';
import '../../../core/journey/journey_leg_mode.dart';
import '../../../core/journey/journey_with_legs.dart';
import 'statistics_summary.dart';

/// Pure aggregation of [entries] into a [StatisticsSummary] (spec 4.6).
/// Walking legs never count toward distance/time (spec 4.6: "Fusswege
/// beim Umsteigen zählen nicht mit").
StatisticsSummary aggregateStatistics(List<JourneyWithLegs> entries) {
  var totalDistance = 0.0;
  var totalTravelTime = Duration.zero;
  var transitLegCount = 0;
  var cancelledLegCount = 0;
  var cumulativeRealDelay = Duration.zero;
  var officiallyOnTime = 0;
  var officiallyDelayed = 0;
  final legCountByCategory = <String, int>{};
  final distanceByCategory = <String, double>{};

  for (final entry in entries) {
    for (final leg in entry.legs) {
      if (!isTransitJourneyLeg(leg)) continue;
      transitLegCount++;
      final distance = leg.distanceMeters ?? 0;
      totalDistance += distance;
      final departure = leg.actualDeparture ?? leg.scheduledDeparture;
      final arrival = leg.actualArrival ?? leg.scheduledArrival;
      totalTravelTime += arrival.difference(departure);
      if (leg.cancelled == true) cancelledLegCount++;

      final category = leg.trafficCategory;
      if (category != null) {
        legCountByCategory.update(category, (n) => n + 1, ifAbsent: () => 1);
        distanceByCategory.update(
          category,
          (d) => d + distance,
          ifAbsent: () => distance,
        );
      }
    }

    if (entry.journey.hasRealtimeData) {
      final delay = realDelay(entry.journey);
      if (delay != null) {
        cumulativeRealDelay += delay;
        if (isOfficiallyOnTime(delay)) {
          officiallyOnTime++;
        } else {
          officiallyDelayed++;
        }
      }
    }
  }

  return StatisticsSummary(
    tripCount: entries.length,
    transitLegCount: transitLegCount,
    totalDistanceMeters: totalDistance,
    totalTravelTime: totalTravelTime,
    cumulativeRealDelay: cumulativeRealDelay,
    officiallyOnTimeCount: officiallyOnTime,
    officiallyDelayedCount: officiallyDelayed,
    cancelledLegCount: cancelledLegCount,
    byCategory: {
      for (final category in legCountByCategory.keys)
        category: TrafficCategoryStat(
          category: category,
          legCount: legCountByCategory[category]!,
          distanceMeters: distanceByCategory[category] ?? 0,
        ),
    },
  );
}
