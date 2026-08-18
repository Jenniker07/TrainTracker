import 'package:flutter/material.dart';

/// Same "Sollzeit durchgestrichen, Istzeit daneben" inline-delay display
/// used in the Verbindungsliste (spec 4.2), reused here for each leg.
class DetailTimeLabel extends StatelessWidget {
  const DetailTimeLabel({
    super.key,
    required this.scheduled,
    required this.actual,
  });

  final DateTime scheduled;
  final DateTime actual;

  String _format(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final delayed = actual.difference(scheduled).inSeconds != 0;
    if (!delayed) {
      return Text(_format(scheduled), style: Theme.of(context).textTheme.titleMedium);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _format(scheduled),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                decoration: TextDecoration.lineThrough,
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
        const SizedBox(width: 4),
        Text(
          _format(actual),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: actual.isAfter(scheduled) ? Colors.red : Colors.green,
              ),
        ),
      ],
    );
  }
}
