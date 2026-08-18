import 'package:flutter/material.dart';

/// The footpath/wait between two transit legs, shown as a compact
/// connector rather than a full leg card.
class TransferConnector extends StatelessWidget {
  const TransferConnector({super.key, required this.durationSeconds});

  final int durationSeconds;

  @override
  Widget build(BuildContext context) {
    final minutes = (durationSeconds / 60).round();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const SizedBox(
            width: 4,
            child: VerticalDivider(thickness: 2),
          ),
          const SizedBox(width: 12),
          Icon(
            Icons.directions_walk,
            size: 16,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(width: 8),
          Text(
            'Umsteigen · $minutes min',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
