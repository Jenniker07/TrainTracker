import '../../../app/traffic_category.dart';
import '../../../core/transitous/mode.dart';

/// Maps the four traffic categories (spec section 3) to the MOTIS transit
/// modes they cover, and back. Ship and cable car are intentionally left
/// unmapped (spec section 9: open point).
const Map<TrafficCategory, List<Mode>> trafficCategoryModes = {
  TrafficCategory.longDistance: [
    Mode.highspeedRail,
    Mode.longDistance,
    Mode.nightRail,
  ],
  TrafficCategory.regional: [
    Mode.regionalRail,
    Mode.regionalFastRail,
    Mode.suburban,
  ],
  TrafficCategory.local: [
    Mode.subway,
    Mode.tram,
    Mode.metro,
  ],
  TrafficCategory.bus: [
    Mode.bus,
    Mode.coach,
  ],
};

TrafficCategory? trafficCategoryForMode(Mode mode) {
  for (final entry in trafficCategoryModes.entries) {
    if (entry.value.contains(mode)) return entry.key;
  }
  return null;
}

List<Mode> modesForCategories(Set<TrafficCategory> categories) {
  return [
    for (final category in categories) ...trafficCategoryModes[category]!,
  ];
}
