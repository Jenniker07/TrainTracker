/// Aggregated numbers for one [StatisticsPeriod] and one [TrafficCategory]
/// (spec 4.6: "Aufschlüsselung zusätzlich nach den vier Farbkategorien" —
/// now five, see `traffic_category.dart`).
class TrafficCategoryStat {
  const TrafficCategoryStat({
    required this.category,
    required this.legCount,
    required this.distanceMeters,
  });

  /// [TrafficCategory.name].
  final String category;
  final int legCount;
  final double distanceMeters;

  double get distanceKm => distanceMeters / 1000;
}

/// Aggregated statistics for one [StatisticsPeriod] (spec 4.6). Only
/// logged journeys (completed + backfilled) contribute; km/travel time
/// come from matched geometry, not straight-line distance, so both read
/// zero until a journey's map-matching has run (spec 4.5).
class StatisticsSummary {
  const StatisticsSummary({
    required this.tripCount,
    required this.transitLegCount,
    required this.totalDistanceMeters,
    required this.totalTravelTime,
    required this.cumulativeRealDelay,
    required this.officiallyOnTimeCount,
    required this.officiallyDelayedCount,
    required this.cancelledLegCount,
    required this.byCategory,
  });

  static const empty = StatisticsSummary(
    tripCount: 0,
    transitLegCount: 0,
    totalDistanceMeters: 0,
    totalTravelTime: Duration.zero,
    cumulativeRealDelay: Duration.zero,
    officiallyOnTimeCount: 0,
    officiallyDelayedCount: 0,
    cancelledLegCount: 0,
    byCategory: {},
  );

  /// Number of logged journeys (spec 4.7: backfilled ones count fully
  /// here, just not toward delay).
  final int tripCount;

  /// Number of transit legs across all journeys — "Anzahl Züge und Busse".
  final int transitLegCount;

  final double totalDistanceMeters;

  /// Sum of pure travel time per transit leg, excluding transfer wait
  /// (spec 4.6).
  final Duration totalTravelTime;

  /// Only over journeys with `hasRealtimeData == true` (spec 4.7).
  final Duration cumulativeRealDelay;
  final int officiallyOnTimeCount;
  final int officiallyDelayedCount;
  final int cancelledLegCount;

  final Map<String, TrafficCategoryStat> byCategory;

  double get totalDistanceKm => totalDistanceMeters / 1000;

  double get averageSpeedKmh {
    final hours = totalTravelTime.inSeconds / 3600;
    if (hours <= 0) return 0;
    return totalDistanceKm / hours;
  }

  int get delayEvaluatedCount => officiallyOnTimeCount + officiallyDelayedCount;

  double? get officiallyOnTimeRatio {
    if (delayEvaluatedCount == 0) return null;
    return officiallyOnTimeCount / delayEvaluatedCount;
  }
}
