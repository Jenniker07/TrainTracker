import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/traffic_category.dart';
import '../../../../core/transitous/leg.dart';
import '../../../../core/transitous/place.dart';
import '../../domain/traffic_category_mode_mapping.dart';
import 'time_label.dart';

/// One transit leg within Verbindungsdetail: code badge, "Richtung X ·
/// duration", departure (with platform + delay), arrival (with platform
/// + delay), and — tappable — its intermediate stops (spec 4.3: "zeigt
/// alle Umstiege mit Gleis und Zeiten"; user request: Zwischenhalte
/// ausklappbar).
class LegDetailCard extends StatefulWidget {
  const LegDetailCard({super.key, required this.leg});

  final Leg leg;

  @override
  State<LegDetailCard> createState() => _LegDetailCardState();
}

class _LegDetailCardState extends State<LegDetailCard> {
  bool _stopsExpanded = false;

  String _formatTime(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final leg = widget.leg;
    final colors = context.colors;
    final brightness = Theme.of(context).brightness;
    final category = trafficCategoryForMode(leg.mode);
    final color = category?.resolve(brightness) ?? colors.text3;
    final isFern = category == TrafficCategory.longDistance;
    final hasIntermediateStops = leg.intermediateStops.isNotEmpty;
    final durationLabel = leg.duration < 3600
        ? '${(leg.duration / 60).round()} min'
        : '${leg.duration ~/ 3600} h ${((leg.duration % 3600) / 60).round().toString().padLeft(2, '0')}';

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
                        leg.shortLabel.isEmpty ? '·' : leg.shortLabel,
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
                        'Richtung ${leg.headsign ?? leg.to.name} · $durationLabel',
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
                        scheduled: leg.scheduledStartTime,
                        actual: leg.startTime,
                        style: TextStyle(fontSize: 16, color: colors.text),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        leg.from.name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, color: colors.text),
                      ),
                    ),
                    if (leg.from.track != null)
                      Text(
                        'Gl. ${leg.from.track}',
                        style: TextStyle(fontSize: 12.5, color: colors.text2),
                      ),
                  ],
                ),
                if (hasIntermediateStops)
                  InkWell(
                    onTap: () =>
                        setState(() => _stopsExpanded = !_stopsExpanded),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const SizedBox(width: 52),
                          Icon(
                            _stopsExpanded
                                ? Icons.expand_less
                                : Icons.expand_more,
                            size: 18,
                            color: colors.text3,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${leg.intermediateStops.length} Zwischenhalte',
                            style: TextStyle(fontSize: 12, color: colors.text3),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (hasIntermediateStops && _stopsExpanded)
                  Padding(
                    padding: const EdgeInsets.only(left: 52),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final stop in leg.intermediateStops)
                          _IntermediateStopRow(
                            stop: stop,
                            formatTime: _formatTime,
                            colors: colors,
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 52),
                      child: TimeLabel(
                        scheduled: leg.scheduledEndTime,
                        actual: leg.endTime,
                        style: TextStyle(fontSize: 16, color: colors.text2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        leg.to.name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, color: colors.text2),
                      ),
                    ),
                    if (leg.to.track != null)
                      Text(
                        'Gl. ${leg.to.track}',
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

class _IntermediateStopRow extends StatelessWidget {
  const _IntermediateStopRow({
    required this.stop,
    required this.formatTime,
    required this.colors,
  });

  final Place stop;
  final String Function(DateTime) formatTime;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    final time = stop.arrival ?? stop.departure;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              time != null ? formatTime(time) : '',
              style: TextStyle(fontSize: 12, color: colors.text3),
            ),
          ),
          Expanded(
            child: Text(
              stop.name,
              style: TextStyle(fontSize: 12, color: colors.text3),
            ),
          ),
          if (stop.track != null)
            Text(
              'Gleis ${stop.track}',
              style: TextStyle(fontSize: 12, color: colors.text3),
            ),
        ],
      ),
    );
  }
}
