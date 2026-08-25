import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/journey/journey_leg_mode.dart';
import '../../../core/journey/journey_providers.dart';
import '../../connection_list/presentation/widgets/transfer_connector.dart';
import '../application/active_journey_providers.dart';
import '../domain/active_journey_quality.dart';
import 'widgets/active_leg_card.dart';

/// Aktive Fahrt (spec 4.4), in-app only — no Live Activity/Live Update
/// widget yet (deferred: needs native platform work). Its own bottom-nav
/// tab so the current trip is always one tap away, per the project
/// owner's request.
class ActiveJourneyScreen extends ConsumerWidget {
  const ActiveJourneyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final journeyAsync = ref.watch(activeJourneyProvider);
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Aktive Fahrt')),
      body: journeyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Fehler: $error', style: TextStyle(color: colors.text2))),
        data: (journey) {
          if (journey == null) {
            return _EmptyState(colors: colors);
          }
          return _ActiveJourneyBody(journey: journey);
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.colors});

  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.train_outlined, size: 40, color: colors.text3),
            const SizedBox(height: 14),
            Text(
              'Keine aktive Fahrt',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: colors.text,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Starte eine Fahrt aus dem Verbindungsdetail heraus, '
              'um sie hier live zu verfolgen.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.5, color: colors.text2),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveJourneyBody extends ConsumerWidget {
  const _ActiveJourneyBody({required this.journey});

  final Journey journey;

  Future<void> _abandonJourney(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Fahrt abbrechen?'),
        content: const Text(
          'Die aktive Fahrt wird verworfen. Es kann jederzeit eine neue '
          'gestartet werden.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Zurück'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD8232A)),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Fahrt abbrechen'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(journeyRepositoryProvider).abandonActiveJourney();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final legsAsync = ref.watch(activeJourneyLegsProvider);

    return legsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) =>
          Center(child: Text('Fehler: $error', style: TextStyle(color: colors.text2))),
      data: (allLegs) {
        final legs = allLegs.where(isTransitJourneyLeg).toList();
        if (legs.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final quality = upcomingTransferQuality(legs, DateTime.now());

        return ListView(
          padding: const EdgeInsets.only(bottom: 26),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${journey.originName} → ${journey.destinationName}',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                      color: colors.text,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (quality != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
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
                          color: switch (quality) {
                            ActiveJourneyQuality.comfortable => colors.ok,
                            ActiveJourneyQuality.tight => const Color(0xFFC98A00),
                            ActiveJourneyQuality.atRisk => const Color(0xFFD8232A),
                          },
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          switch (quality) {
                            ActiveJourneyQuality.comfortable => 'Anschluss gesichert',
                            ActiveJourneyQuality.tight => 'Anschluss knapp',
                            ActiveJourneyQuality.atRisk => 'Anschluss gefährdet',
                          },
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
            for (var i = 0; i < legs.length; i++) ...[
              if (i > 0)
                TransferConnector(
                  durationSeconds: (legs[i].actualDeparture ?? legs[i].scheduledDeparture)
                      .difference(legs[i - 1].actualArrival ?? legs[i - 1].scheduledArrival)
                      .inSeconds
                      .clamp(0, 1 << 30),
                  fromTrack: legs[i - 1].toActualTrack ?? legs[i - 1].toScheduledTrack,
                  toTrack: legs[i].fromActualTrack ?? legs[i].fromScheduledTrack,
                ),
              ActiveLegCard(leg: legs[i]),
            ],
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Text(
                    'Die Fahrt schliesst sich automatisch ab, sobald die '
                    'Ankunftszeit erreicht ist.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11.5, color: colors.text3),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      style: TextButton.styleFrom(foregroundColor: colors.text3),
                      onPressed: () => _abandonJourney(context, ref),
                      child: const Text('Fahrt abbrechen'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
