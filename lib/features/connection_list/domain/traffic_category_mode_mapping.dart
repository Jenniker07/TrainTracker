import '../../../app/traffic_category.dart';
import '../../../core/transitous/mode.dart';

/// Maps the five traffic categories (spec section 3) to the MOTIS transit
/// modes they cover, and back. `arealLift` is mapped alongside `aerialLift`
/// defensively, since the MOTIS `Mode` schema exposes both spellings
/// (`mode.dart`) and it's unconfirmed which one (if not both) actually
/// appears on the wire.
const Map<TrafficCategory, List<Mode>> trafficCategoryModes = {
  TrafficCategory.longDistance: [
    Mode.highspeedRail,
    Mode.longDistance,
    Mode.nightRail,
  ],
  TrafficCategory.regional: [
    Mode.regionalRail,
    Mode.regionalFastRail,
  ],
  TrafficCategory.local: [
    Mode.subway,
    Mode.tram,
    Mode.metro,
    Mode.suburban,
  ],
  TrafficCategory.bus: [
    Mode.bus,
    Mode.coach,
  ],
  TrafficCategory.shipAndCableCar: [
    Mode.ferry,
    Mode.cableCar,
    Mode.aerialLift,
    Mode.arealLift,
    Mode.funicular,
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
