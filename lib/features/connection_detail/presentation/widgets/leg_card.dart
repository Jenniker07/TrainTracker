import 'package:flutter/material.dart';

import '../../../../core/transitous/leg.dart';
import '../../../connection_list/domain/traffic_category_mode_mapping.dart';
import 'detail_time_label.dart';

/// One transit leg: departure (with platform + delay), train label, and
/// arrival (with platform + delay). Spec 4.3: "zeigt alle Umstiege mit
/// Gleis und Zeiten", "Zugnummer sichtbar".
class LegCard extends StatelessWidget {
  const LegCard({super.key, required this.leg});

  final Leg leg;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final category = trafficCategoryForMode(leg.mode);
    final color =
        category?.resolve(brightness) ?? Theme.of(context).colorScheme.outline;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 4, height: 64, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  leg.shortLabel.isEmpty
                      ? 'Zu Fuss'
                      : '${leg.shortLabel} → ${leg.headsign ?? leg.to.name}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    DetailTimeLabel(
                      scheduled: leg.scheduledStartTime,
                      actual: leg.startTime,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(leg.from.name)),
                    if (leg.from.track != null) Text('Gleis ${leg.from.track}'),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    DetailTimeLabel(
                      scheduled: leg.scheduledEndTime,
                      actual: leg.endTime,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(leg.to.name)),
                    if (leg.to.track != null) Text('Gleis ${leg.to.track}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
