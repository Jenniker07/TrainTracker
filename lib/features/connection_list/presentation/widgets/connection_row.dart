import 'package:flutter/material.dart';

import '../../../../core/transitous/itinerary.dart';
import '../../domain/connection_quality.dart';
import 'connection_timeline.dart';

class ConnectionRow extends StatelessWidget {
  const ConnectionRow({super.key, required this.itinerary, this.onTap});

  final Itinerary itinerary;
  final VoidCallback? onTap;

  String _formatTime(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }

  String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours == 0) return '${minutes}min';
    return '${hours}h ${minutes}min';
  }

  @override
  Widget build(BuildContext context) {
    final transitLegs = itinerary.transitLegs;
    final firstLeg = itinerary.firstTransitLeg;
    final quality = connectionQualityOf(itinerary);
    final departureDelay = firstLeg?.departureDelay ?? Duration.zero;
    final arrivalDelay =
        transitLegs.isNotEmpty ? transitLegs.last.arrivalDelay : Duration.zero;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _TimeLabel(
                  scheduled: itinerary.startTime.subtract(departureDelay),
                  actual: itinerary.startTime,
                  format: _formatTime,
                ),
                if (firstLeg?.from.track != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    'Gleis ${firstLeg!.from.track}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                const Spacer(),
                _TimeLabel(
                  scheduled: itinerary.endTime.subtract(arrivalDelay),
                  actual: itinerary.endTime,
                  format: _formatTime,
                ),
              ],
            ),
            const SizedBox(height: 8),
            ConnectionTimeline(transitLegs: transitLegs),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    firstLeg == null
                        ? _formatDuration(itinerary.duration)
                        : '${_formatDuration(itinerary.duration)} · '
                            '${firstLeg.shortLabel} → '
                            '${firstLeg.headsign ?? firstLeg.to.name}',
                    style: Theme.of(context).textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: quality.color,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeLabel extends StatelessWidget {
  const _TimeLabel({
    required this.scheduled,
    required this.actual,
    required this.format,
  });

  final DateTime scheduled;
  final DateTime actual;
  final String Function(DateTime) format;

  @override
  Widget build(BuildContext context) {
    final delayed = actual.difference(scheduled).inSeconds != 0;
    if (!delayed) {
      return Text(format(scheduled), style: Theme.of(context).textTheme.titleMedium);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          format(scheduled),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                decoration: TextDecoration.lineThrough,
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
        const SizedBox(width: 4),
        Text(
          format(actual),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: actual.isAfter(scheduled) ? Colors.red : Colors.green,
              ),
        ),
      ],
    );
  }
}
