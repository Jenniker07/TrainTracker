import 'package:flutter/material.dart';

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
      };

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Wrap(
      spacing: 8,
      children: [
        for (final category in TrafficCategory.values)
          FilterChip(
            label: Text(_label(category)),
            selected: selected.contains(category),
            avatar: CircleAvatar(
              backgroundColor: category.resolve(brightness),
            ),
            onSelected: (_) => onToggle(category),
          ),
      ],
    );
  }
}
