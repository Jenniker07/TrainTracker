import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../domain/train_formation.dart';

/// Wagenreihung display ("Wagenblöcke" layout): one block per wagon
/// with an occupancy bar, class, and notes, grouped into sectors below.
///
/// Not used by [ConnectionDetailScreen] yet — see [TrainFormationWagon]
/// for why. Ready to wire up once the Formations-API integration lands.
class TrainFormationView extends StatelessWidget {
  const TrainFormationView({
    super.key,
    required this.wagons,
    required this.trainLabel,
    required this.platform,
  });

  final List<TrainFormationWagon> wagons;
  final String trainLabel;
  final String platform;

  Color _occupancyColor(AppColors colors, Occupancy occupancy) =>
      switch (occupancy) {
        Occupancy.low => colors.ok,
        Occupancy.medium => const Color(0xFFC98A00),
        Occupancy.high => const Color(0xFFD8232A),
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final sectors = <String>[];
    final sectorCounts = <String, int>{};
    for (final wagon in wagons) {
      if (!sectors.contains(wagon.sector)) sectors.add(wagon.sector);
      sectorCounts[wagon.sector] = (sectorCounts[wagon.sector] ?? 0) + 1;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WAGENREIHUNG',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                  color: colors.text3,
                ),
              ),
              Text(
                '$trainLabel · $platform',
                style: TextStyle(fontSize: 11.5, color: colors.text3),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border.all(color: colors.line2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final wagon in wagons)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Column(
                            children: [
                              Container(
                                height: 3,
                                decoration: BoxDecoration(
                                  color: _occupancyColor(
                                    colors,
                                    wagon.occupancy,
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: colors.surface2,
                                  borderRadius: BorderRadius.circular(5),
                                  border: wagon.wagonClass == WagonClass.first
                                      ? Border.all(color: colors.text, width: 2)
                                      : Border.all(color: colors.line),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      wagon.number,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: colors.text,
                                      ),
                                    ),
                                    Text(
                                      switch (wagon.wagonClass) {
                                        WagonClass.first => '1.',
                                        WagonClass.second => '2.',
                                        WagonClass.restaurant => 'WR',
                                      },
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        color: colors.text2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final sector in sectors)
                      Expanded(
                        flex: sectorCounts[sector]!,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: colors.chip,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              'Sektor $sector',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                                color: colors.text2,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 9),
                Container(
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: colors.line2)),
                  ),
                  padding: const EdgeInsets.only(top: 9),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      _LegendItem(
                        color: colors.ok,
                        label: 'gering',
                        colors: colors,
                      ),
                      _LegendItem(
                        color: const Color(0xFFC98A00),
                        label: 'mittel',
                        colors: colors,
                      ),
                      _LegendItem(
                        color: const Color(0xFFD8232A),
                        label: 'hoch',
                        colors: colors,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.label,
    required this.colors,
  });

  final Color color;
  final String label;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 3, color: color),
        const SizedBox(width: 5),
        Text(label, style: TextStyle(fontSize: 11, color: colors.text2)),
      ],
    );
  }
}
