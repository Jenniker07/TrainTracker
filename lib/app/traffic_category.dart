import 'package:flutter/material.dart';

/// The four traffic categories from the color system (spec section 3).
/// Color encodes the mode of transport consistently across search,
/// statistics, and the map.
enum TrafficCategory {
  longDistance,
  regional,
  local,
  bus;

  Color light() => switch (this) {
        TrafficCategory.longDistance => const Color(0xFF111111),
        TrafficCategory.regional => const Color(0xFFD8232A),
        TrafficCategory.local => const Color(0xFF0071B8),
        TrafficCategory.bus => const Color(0xFFC98A00),
      };

  Color dark() => switch (this) {
        TrafficCategory.longDistance => const Color(0xFFFFFFFF),
        TrafficCategory.regional => const Color(0xFFFF5A5F),
        TrafficCategory.local => const Color(0xFF4DA6FF),
        TrafficCategory.bus => const Color(0xFFFFD54A),
      };

  Color resolve(Brightness brightness) =>
      brightness == Brightness.dark ? dark() : light();
}
