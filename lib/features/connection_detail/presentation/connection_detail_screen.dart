import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_colors.dart';
import '../../../core/journey/journey_providers.dart';
import '../../../core/transitous/itinerary.dart';
import '../../active_journey/application/active_journey_providers.dart';
import '../../connection_list/application/connection_list_providers.dart';
import '../../connection_list/domain/connection_quality.dart';
import '../../connection_list/presentation/widgets/leg_detail_card.dart';
import '../../connection_list/presentation/widgets/time_label.dart';
import '../../connection_list/presentation/widgets/transfer_connector.dart';

class ConnectionDetailScreen extends ConsumerWidget {
  const ConnectionDetailScreen({super.key});

  Future<void> _startActiveJourney(
    BuildContext context,
    WidgetRef ref,
    Itinerary itinerary,
  ) async {
    if (itinerary.endTime.isBefore(DateTime.now())) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Verbindung liegt in der Vergangenheit'),
          content: const Text(
            'Diese Verbindung ist bereits angekommen. Aktive Fahrten sind '
            'nur für laufende oder bevorstehende Verbindungen gedacht — '
            'nutze stattdessen "Fahrt nachtragen", um sie im Nachhinein zu erfassen.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Verstanden'),
            ),
          ],
        ),
      );
      return;
    }
    final hasActive = ref.read(activeJourneyProvider).value != null;
    if (hasActive) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Aktive Fahrt ersetzen?'),
          content: const Text(
            'Es kann nur eine aktive Fahrt geben. Die bisherige wird '
            'verworfen und durch diese ersetzt.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Ersetzen'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }
    if (!context.mounted) return;
    await ref.read(journeyRepositoryProvider).startJourney(itinerary);
    if (!context.mounted) return;
    context.go('/active-journey');
  }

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
    final itinerary = ref.watch(selectedItineraryProvider);
    final colors = context.colors;

    if (itinerary == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Verbindungsdetail')),
        body: const Center(child: Text('Keine Verbindung ausgewählt.')),
      );
    }

    final transitLegs = itinerary.transitLegs;
    final departureDelay =
        transitLegs.isNotEmpty ? transitLegs.first.departureDelay : Duration.zero;
    final arrivalDelay =
        transitLegs.isNotEmpty ? transitLegs.last.arrivalDelay : Duration.zero;
    final showAmpel = hasConnectionQualityIndicator(itinerary);
    final quality = connectionQualityOf(itinerary);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 156,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.chevron_left, size: 20),
              label: const Text('Verbindungen'),
              style: TextButton.styleFrom(
                foregroundColor: colors.text,
                backgroundColor: colors.surface,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                  side: BorderSide(color: colors.line),
                ),
              ),
            ),
          ),
        ),
        title: const SizedBox.shrink(),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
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
                        fontSize: 27,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.4,
                        color: colors.text,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '→',
                        style: TextStyle(fontSize: 20, color: colors.text3),
                      ),
                    ),
                    TimeLabel(
                      scheduled: itinerary.endTime.subtract(arrivalDelay),
                      actual: itinerary.endTime,
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.4,
                        color: colors.text,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${_formatDuration(itinerary.duration)} · '
                  '${_changeText(transitLegs.length)}',
                  style: TextStyle(fontSize: 13, color: colors.text2),
                ),
              ],
            ),
          ),
          if (showAmpel)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: Border.all(color: colors.line2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: quality.colorFor(colors),
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        connectionQualityLabel(itinerary, quality),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: colors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 4),
          for (var t = 0; t < transitLegs.length; t++) ...[
            if (t > 0)
              TransferConnector(
                durationSeconds: transitLegs[t]
                    .startTime
                    .difference(transitLegs[t - 1].endTime)
                    .inSeconds
                    .clamp(0, 1 << 30),
                fromTrack: transitLegs[t - 1].to.track,
                toTrack: transitLegs[t].from.track,
              ),
            LegDetailCard(leg: transitLegs[t]),
          ],
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 26),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.text,
                      foregroundColor: colors.onFern,
                      padding: const EdgeInsets.symmetric(vertical: 17),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onPressed: () => _startActiveJourney(context, ref, itinerary),
                    child: const Text('Als aktive Fahrt starten'),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  'Es kann nur eine aktive Fahrt geben.',
                  style: TextStyle(fontSize: 11.5, color: colors.text3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
