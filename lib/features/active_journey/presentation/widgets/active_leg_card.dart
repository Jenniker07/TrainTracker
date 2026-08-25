import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/traffic_category.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/transitous/mode.dart';
import '../../../connection_list/domain/traffic_category_mode_mapping.dart';
import '../../../connection_list/presentation/widgets/time_label.dart';

/// One leg of the active journey — same visual language as
/// `LegDetailCard` (Verbindungsdetail), adapted for the persisted
/// [JourneyLeg] row instead of a search-time `Leg`.
///
/// "Nächster Halt" per spec 4.4 is shown at leg granularity (this leg's
/// destination) rather than intermediate-stop granularity — JourneyLegs
/// doesn't persist intermediate stops, only each leg's endpoints.
class ActiveLegCard extends StatelessWidget {
  const ActiveLegCard({super.key, required this.leg});

  final JourneyLeg leg;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final brightness = Theme.of(context).brightness;
    final mode = Mode.fromJson(leg.mode);
    final category = mode != null ? trafficCategoryForMode(mode) : null;
    final color = category?.resolve(brightness) ?? colors.text3;
    final isFern = category == TrafficCategory.longDistance;
    final label = (leg.displayName != null && leg.displayName!.isNotEmpty)
        ? leg.displayName!
        : (leg.routeShortName ?? leg.tripShortName ?? '·');
    final fromTrack = leg.fromActualTrack ?? leg.fromScheduledTrack;
    final toTrack = leg.toActualTrack ?? leg.toScheduledTrack;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.line2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            margin: const EdgeInsets.only(top: 3, bottom: 3),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
            constraints: const BoxConstraints(minHeight: 56),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: isFern ? colors.onFern : Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Richtung ${leg.headsign ?? leg.toName}',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, color: colors.text2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 52),
                      child: TimeLabel(
                        scheduled: leg.scheduledDeparture,
                        actual: leg.actualDeparture ?? leg.scheduledDeparture,
                        style: TextStyle(fontSize: 16, color: colors.text),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        leg.fromName,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, color: colors.text),
                      ),
                    ),
                    if (fromTrack != null)
                      Text(
                        'Gl. $fromTrack',
                        style: TextStyle(fontSize: 12.5, color: colors.text2),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 52),
                      child: TimeLabel(
                        scheduled: leg.scheduledArrival,
                        actual: leg.actualArrival ?? leg.scheduledArrival,
                        style: TextStyle(fontSize: 16, color: colors.text2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        leg.toName,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, color: colors.text2),
                      ),
                    ),
                    if (toTrack != null)
                      Text(
                        'Gl. $toTrack',
                        style: TextStyle(fontSize: 12.5, color: colors.text2),
                      ),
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
