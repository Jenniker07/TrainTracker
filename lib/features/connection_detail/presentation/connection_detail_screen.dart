import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../connection_list/application/connection_list_providers.dart';
import 'widgets/leg_card.dart';
import 'widgets/transfer_connector.dart';

class ConnectionDetailScreen extends ConsumerWidget {
  const ConnectionDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itinerary = ref.watch(selectedItineraryProvider);

    if (itinerary == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Verbindungsdetail')),
        body: const Center(
          child: Text('Keine Verbindung ausgewählt.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Verbindungsdetail')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: itinerary.legs.length,
              itemBuilder: (context, index) {
                final leg = itinerary.legs[index];
                if (leg.isTransit) {
                  return LegCard(leg: leg);
                }
                return TransferConnector(durationSeconds: leg.duration);
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () => context.push(
                  '/search/results/detail/'
                  '${Uri.encodeComponent(itinerary.id)}/active-journey',
                ),
                child: const Text('Als aktive Fahrt speichern'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
