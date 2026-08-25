import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/traffic_category.dart';

class TrafficCategoryFilterChips extends StatelessWidget {
  const TrafficCategoryFilterChips({
    super.key,
    required this.selected,
    required this.onToggle,
  });

  final Set<TrafficCategory> selected;
  final ValueChanged<TrafficCategory> onToggle;

  String _label(TrafficCategory category) => switch (category) {
        TrafficCategory.longDistance => 'Fernverkehr',
        TrafficCategory.regional => 'Regionalverkehr',
        TrafficCategory.local => 'Nahverkehr',
        TrafficCategory.bus => 'Bus',
        TrafficCategory.shipAndCableCar => 'Schiff/Seilbahn',
      };

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final colors = context.colors;
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: [
        for (final category in TrafficCategory.values)
          _CategoryChip(
            label: _label(category),
            dotColor: category.resolve(brightness),
            selected: selected.contains(category),
            colors: colors,
            onTap: () => onToggle(category),
          ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.dotColor,
    required this.selected,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final Color dotColor;
  final bool selected;
  final AppColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? colors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: selected ? colors.line : colors.line2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: dotColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: selected ? colors.text : colors.text3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
