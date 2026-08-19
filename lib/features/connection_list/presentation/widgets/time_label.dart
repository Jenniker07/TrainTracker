import 'package:flutter/material.dart';

/// Inline delay display (spec 4.2: "Sollzeit durchgestrichen, Istzeit
/// daneben").
class TimeLabel extends StatelessWidget {
  const TimeLabel({
    super.key,
    required this.scheduled,
    required this.actual,
    this.style,
  });

  final DateTime scheduled;
  final DateTime actual;
  final TextStyle? style;

  String _format(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? Theme.of(context).textTheme.titleMedium;
    final delayed = actual.difference(scheduled).inSeconds != 0;
    if (!delayed) {
      return Text(_format(scheduled), style: baseStyle);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _format(scheduled),
          style: baseStyle?.copyWith(
            decoration: TextDecoration.lineThrough,
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          _format(actual),
          style: baseStyle?.copyWith(
            color: actual.isAfter(scheduled) ? Colors.red : Colors.green,
          ),
        ),
      ],
    );
  }
}
