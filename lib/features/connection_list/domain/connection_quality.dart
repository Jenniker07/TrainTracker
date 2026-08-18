import 'package:flutter/material.dart';

import '../../../core/transitous/itinerary.dart';

/// Anschluss-Ampel (spec 4.2/4.4): a simple traffic light for how
/// comfortable the tightest transfer in an itinerary is.
///
/// Thresholds are not specified by the project spec; this is a
/// reasonable default (tight < 3 min, comfortable >= 7 min) that can be
/// adjusted once the transfer-speed settings page is wired up.
enum ConnectionQuality {
  comfortable,
  tight,
  atRisk;

  Color get color => switch (this) {
        ConnectionQuality.comfortable => Colors.green,
        ConnectionQuality.tight => Colors.orange,
        ConnectionQuality.atRisk => Colors.red,
      };
}

ConnectionQuality connectionQualityOf(Itinerary itinerary) {
  final transitLegs = itinerary.transitLegs;
  if (transitLegs.length <= 1) return ConnectionQuality.comfortable;

  Duration? minBuffer;
  for (var i = 0; i < transitLegs.length - 1; i++) {
    final buffer = transitLegs[i + 1].startTime.difference(
          transitLegs[i].endTime,
        );
    if (minBuffer == null || buffer < minBuffer) minBuffer = buffer;
  }

  if (minBuffer == null) return ConnectionQuality.comfortable;
  if (minBuffer < const Duration(minutes: 3)) return ConnectionQuality.atRisk;
  if (minBuffer < const Duration(minutes: 7)) return ConnectionQuality.tight;
  return ConnectionQuality.comfortable;
}
