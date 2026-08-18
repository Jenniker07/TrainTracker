import 'package:flutter/material.dart';

import '../../../../core/transitous/leg.dart';
import '../../domain/traffic_category_mode_mapping.dart';

/// A single line with dots for each transfer, colored by traffic category
/// (spec 4.2: "Ein Strich mit Punkten für die Umstiege, in den
/// Kategorienfarben").
class ConnectionTimeline extends StatelessWidget {
  const ConnectionTimeline({super.key, required this.transitLegs});

  final List<Leg> transitLegs;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    if (transitLegs.isEmpty) return const SizedBox(height: 8);

    final children = <Widget>[];
    for (var i = 0; i < transitLegs.length; i++) {
      final leg = transitLegs[i];
      final category = trafficCategoryForMode(leg.mode);
      final color = category?.resolve(brightness) ??
          Theme.of(context).colorScheme.outline;

      if (i > 0) {
        children.add(
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              border: Border.all(
                color: Theme.of(context).scaffoldBackgroundColor,
                width: 2,
              ),
            ),
          ),
        );
      }
      children.add(
        Expanded(
          flex: leg.duration.clamp(1, 1 << 30),
          child: Container(height: 4, color: color),
        ),
      );
    }

    return Row(children: children);
  }
}
