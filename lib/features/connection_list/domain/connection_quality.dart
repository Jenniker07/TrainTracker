import 'package:flutter/material.dart';

import '../../../app/app_colors.dart';
import '../../../core/transitous/itinerary.dart';

/// Anschluss-Ampel (spec 4.2/4.4): a simple traffic light for how
/// comfortable the tightest transfer in an itinerary is.
///
/// Thresholds are not specified by the project spec; this is a
/// reasonable default (at risk < 3 min, tight < 7 min) that can be
/// adjusted once the transfer-speed settings page is wired up.
enum ConnectionQuality {
  comfortable,
  tight,
  atRisk;

  Color colorFor(AppColors colors) => switch (this) {
        ConnectionQuality.comfortable => colors.ok,
        ConnectionQuality.tight => const Color(0xFFC98A00),
        ConnectionQuality.atRisk => const Color(0xFFD8232A),
      };
}

/// Only relevant with at least one transfer — direct connections have
/// nothing to assess and show no indicator at all.
bool hasConnectionQualityIndicator(Itinerary itinerary) =>
    itinerary.transitLegs.length > 1;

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

String connectionQualityLabel(Itinerary itinerary, ConnectionQuality quality) {
  switch (quality) {
    case ConnectionQuality.comfortable:
      return 'Anschluss gesichert';
    case ConnectionQuality.atRisk:
      return 'Anschluss gefährdet';
    case ConnectionQuality.tight:
      final transitLegs = itinerary.transitLegs;
      var minBuffer = transitLegs[1].startTime.difference(
        transitLegs[0].endTime,
      );
      var stationName = transitLegs[0].to.name;
      for (var i = 1; i < transitLegs.length - 1; i++) {
        final buffer = transitLegs[i + 1].startTime.difference(
          transitLegs[i].endTime,
        );
        if (buffer < minBuffer) {
          minBuffer = buffer;
          stationName = transitLegs[i].to.name;
        }
      }
      return 'Anschluss knapp — ${minBuffer.inMinutes} min in $stationName';
  }
}
