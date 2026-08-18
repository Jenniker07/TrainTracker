import 'package:flutter/material.dart';

import '../../../../core/transfer_speed.dart';

class TransferSpeedSelector extends StatelessWidget {
  const TransferSpeedSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final TransferSpeed value;
  final ValueChanged<TransferSpeed> onChanged;

  String _label(TransferSpeed speed) => switch (speed) {
        TransferSpeed.slow => 'Langsam',
        TransferSpeed.normal => 'Normal',
        TransferSpeed.fast => 'Schnell',
      };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Umsteige-Tempo'),
        const SizedBox(height: 8),
        SegmentedButton<TransferSpeed>(
          segments: [
            for (final speed in TransferSpeed.values)
              ButtonSegment(value: speed, label: Text(_label(speed))),
          ],
          selected: {value},
          onSelectionChanged: (selection) => onChanged(selection.first),
        ),
      ],
    );
  }
}
