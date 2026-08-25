import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../domain/statistics_period.dart';

/// Tag/Woche/Monat/Jahr segmented control (spec 4.6), same visual
/// language as `TransferSpeedSelector`.
class PeriodTypeSelector extends StatelessWidget {
  const PeriodTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final StatisticsPeriodType value;
  final ValueChanged<StatisticsPeriodType> onChanged;

  String _label(StatisticsPeriodType type) => switch (type) {
        StatisticsPeriodType.day => 'Tag',
        StatisticsPeriodType.week => 'Woche',
        StatisticsPeriodType.month => 'Monat',
        StatisticsPeriodType.year => 'Jahr',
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
          for (final type in StatisticsPeriodType.values)
            Expanded(
              child: _SegmentButton(
                selected: value == type,
                label: _label(type),
                colors: colors,
                onTap: () => onChanged(type),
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
    required this.colors,
    required this.onTap,
  });

  final bool selected;
  final String label;
  final AppColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: selected ? colors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: selected ? colors.text : colors.text2,
          ),
        ),
      ),
    );
  }
}
