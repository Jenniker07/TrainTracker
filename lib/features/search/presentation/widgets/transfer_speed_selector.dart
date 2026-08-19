import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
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

  String _delta(TransferSpeed speed) => switch (speed) {
        TransferSpeed.slow => '+5 min',
        TransferSpeed.normal => '+2 min',
        TransferSpeed.fast => '±0 min',
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.chip,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          for (final speed in TransferSpeed.values)
            Expanded(
              child: _SegmentButton(
                selected: value == speed,
                label: _label(speed),
                sub: _delta(speed),
                colors: colors,
                onTap: () => onChanged(speed),
              ),
            ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.selected,
    required this.label,
    required this.sub,
    required this.colors,
    required this.onTap,
  });

  final bool selected;
  final String label;
  final String sub;
  final AppColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? colors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: selected ? colors.text : colors.text2,
              ),
            ),
            Text(
              sub,
              style: TextStyle(
                fontSize: 11,
                color: selected ? colors.text2 : colors.text3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
