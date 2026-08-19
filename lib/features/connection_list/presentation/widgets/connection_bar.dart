import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../core/transitous/leg.dart';
import '../../domain/traffic_category_mode_mapping.dart';

/// Proportional multi-segment bar: one segment per leg (transit legs
/// colored by traffic category, walk/wait legs shown as a dimmed
/// neutral segment), width proportional to that leg's share of the
/// itinerary's total duration.
class ConnectionBar extends StatelessWidget {
  const ConnectionBar({super.key, required this.legs});

  final List<Leg> legs;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final brightness = Theme.of(context).brightness;
    final totalSeconds = legs.fold<int>(0, (sum, l) => sum + l.duration);
    if (totalSeconds <= 0) return const SizedBox(height: 8);

    return Row(
      children: [
        for (final leg in legs) ...[
          if (leg != legs.first) const SizedBox(width: 2),
          Expanded(
            flex: leg.duration.clamp(1, 1 << 30),
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: leg.isTransit
                    ? (trafficCategoryForMode(leg.mode)?.resolve(brightness) ??
                        colors.text3)
                    : colors.text3.withValues(alpha: 0.35),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
