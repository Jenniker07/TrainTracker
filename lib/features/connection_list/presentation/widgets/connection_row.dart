import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/traffic_category.dart';
import '../../../../core/transitous/itinerary.dart';
import '../../application/connection_list_providers.dart';
import '../../domain/traffic_category_mode_mapping.dart';
import 'connection_bar.dart';
import 'time_label.dart';

/// A connection card in the "Zeitleiste" layout: times + duration on
/// top, a proportional multi-segment bar, and a bottom line with the
/// first train's code, platform, destination and transfer count.
/// Tapping navigates to the Verbindungsdetail page.
class ConnectionRow extends ConsumerWidget {
  const ConnectionRow({super.key, required this.itinerary});

  final Itinerary itinerary;

  String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours == 0) return '$minutes min';
    return '$hours h ${minutes.toString().padLeft(2, '0')}';
  }

  String _changeText(int transitLegCount) {
    if (transitLegCount <= 1) return 'direkt';
    final transfers = transitLegCount - 1;
    return transfers == 1 ? '1 Umstieg' : '$transfers Umstiege';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final brightness = Theme.of(context).brightness;
    final transitLegs = itinerary.transitLegs;
    final firstLeg = itinerary.firstTransitLeg;
    final departureDelay = firstLeg?.departureDelay ?? Duration.zero;
    final arrivalDelay =
        transitLegs.isNotEmpty ? transitLegs.last.arrivalDelay : Duration.zero;
    final badgeColor = firstLeg == null
        ? colors.text3
        : (trafficCategoryForMode(firstLeg.mode)?.resolve(brightness) ??
            colors.text3);
    final isFern = firstLeg != null &&
        trafficCategoryForMode(firstLeg.mode) == TrafficCategory.longDistance;

    return InkWell(
      onTap: () {
        ref.read(selectedItineraryProvider.notifier).select(itinerary);
        context.push(
          '/search/results/detail/${Uri.encodeComponent(itinerary.id)}',
        );
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border.all(color: colors.line2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                TimeLabel(
                  scheduled: itinerary.startTime.subtract(departureDelay),
                  actual: itinerary.startTime,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w500,
                    color: colors.text,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    '→',
                    style: TextStyle(fontSize: 19, color: colors.text3),
                  ),
                ),
                TimeLabel(
                  scheduled: itinerary.endTime.subtract(arrivalDelay),
                  actual: itinerary.endTime,
                  style: TextStyle(fontSize: 19, color: colors.text2),
                ),
                const Spacer(),
                Text(
                  _formatDuration(itinerary.duration),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: colors.text,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 11),
            ConnectionBar(legs: itinerary.legs),
            const SizedBox(height: 11),
            Row(
              children: [
                if (firstLeg != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      firstLeg.shortLabel,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: isFern ? colors.onFern : Colors.white,
                      ),
                    ),
                  ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    firstLeg == null
                        ? _changeText(transitLegs.length)
                        : 'Gl. ${firstLeg.from.track ?? '–'} · '
                            '${firstLeg.headsign ?? firstLeg.to.name} · '
                            '${_changeText(transitLegs.length)}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12.5, color: colors.text2),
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
