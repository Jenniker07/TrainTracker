import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_colors.dart';
import '../../../app/traffic_category.dart';
import '../application/statistics_providers.dart';
import '../domain/statistics_summary.dart';
import 'widgets/period_type_selector.dart';
import 'widgets/stat_tile.dart';

/// Statistik (spec 4.6): period switcher, one hero metric, a bento grid
/// of detail tiles, and a breakdown by traffic category.
class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  String _formatDelay(Duration delay) {
    final totalMinutes = delay.inSeconds / 60;
    final sign = totalMinutes > 0 ? '+' : '';
    return '$sign${totalMinutes.round()} min';
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours == 0) return '$minutes min';
    return '$hours h ${minutes.toString().padLeft(2, '0')}';
  }

  String _categoryLabel(String categoryName) {
    final category = TrafficCategory.values.byName(categoryName);
    return switch (category) {
      TrafficCategory.longDistance => 'Fernverkehr',
      TrafficCategory.regional => 'Regionalverkehr',
      TrafficCategory.local => 'Nahverkehr',
      TrafficCategory.bus => 'Bus',
      TrafficCategory.shipAndCableCar => 'Schiff/Seilbahn',
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final period = ref.watch(statisticsPeriodProvider);
    final summaryAsync = ref.watch(statisticsSummaryProvider);
    final controller = ref.read(statisticsPeriodProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 26),
          children: [
            Text(
              'Statistik',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.4,
                color: colors.text,
              ),
            ),
            const SizedBox(height: 18),
            PeriodTypeSelector(value: period.type, onChanged: controller.setType),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  onPressed: () => controller.shift(-1),
                  icon: const Icon(Icons.chevron_left),
                  color: colors.text2,
                ),
                Expanded(
                  child: Text(
                    period.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: colors.text,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.shift(1),
                  icon: const Icon(Icons.chevron_right),
                  color: colors.text2,
                ),
              ],
            ),
            const SizedBox(height: 18),
            summaryAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stackTrace) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text('Fehler: $error', style: TextStyle(color: colors.text2)),
                ),
              ),
              data: (summary) => _StatisticsBody(
                summary: summary,
                colors: colors,
                formatDelay: _formatDelay,
                formatDuration: _formatDuration,
                categoryLabel: _categoryLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatisticsBody extends StatelessWidget {
  const _StatisticsBody({
    required this.summary,
    required this.colors,
    required this.formatDelay,
    required this.formatDuration,
    required this.categoryLabel,
  });

  final StatisticsSummary summary;
  final AppColors colors;
  final String Function(Duration) formatDelay;
  final String Function(Duration) formatDuration;
  final String Function(String) categoryLabel;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final onTimeRatio = summary.officiallyOnTimeRatio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'GEFAHRENE KILOMETER',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.2,
            color: colors.text3,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${summary.totalDistanceKm.toStringAsFixed(1)} km',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
            color: colors.text,
          ),
        ),
        if (summary.tripCount > 0 && summary.totalDistanceMeters == 0)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              'Kartenabgleich für diese Fahrten steht noch aus.',
              style: TextStyle(fontSize: 11.5, color: colors.text3),
            ),
          ),
        const SizedBox(height: 22),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.5,
          children: [
            StatTile(
              label: 'Ø Geschwindigkeit',
              value: '${summary.averageSpeedKmh.toStringAsFixed(0)} km/h',
            ),
            StatTile(
              label: 'Fahrten',
              value: '${summary.tripCount}',
            ),
            StatTile(
              label: 'Züge/Busse',
              value: '${summary.transitLegCount}',
            ),
            StatTile(
              label: 'Reine Fahrzeit',
              value: formatDuration(summary.totalTravelTime),
            ),
            StatTile(
              label: 'Realverspätung',
              value: formatDelay(summary.cumulativeRealDelay),
              accentColor: summary.cumulativeRealDelay.isNegative
                  ? colors.ok
                  : (summary.cumulativeRealDelay > Duration.zero ? const Color(0xFFD8232A) : null),
            ),
            StatTile(
              label: 'Pünktlichkeit',
              value: onTimeRatio == null
                  ? '–'
                  : '${(onTimeRatio * 100).round()}%',
              subtitle: onTimeRatio == null ? null : '< 3 min Verspätung',
            ),
            if (summary.cancelledLegCount > 0)
              StatTile(
                label: 'Ausfälle',
                value: '${summary.cancelledLegCount}',
                accentColor: const Color(0xFFD8232A),
              ),
          ],
        ),
        if (summary.byCategory.isNotEmpty) ...[
          const SizedBox(height: 22),
          Text(
            'NACH VERKEHRSART',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
              color: colors.text3,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border.all(color: colors.line2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                for (final category in TrafficCategory.values)
                  if (summary.byCategory[category.name] case final stat?)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: category.resolve(brightness),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              categoryLabel(category.name),
                              style: TextStyle(fontSize: 13.5, color: colors.text),
                            ),
                          ),
                          Text(
                            '${stat.legCount} · ${stat.distanceKm.toStringAsFixed(1)} km',
                            style: TextStyle(fontSize: 12.5, color: colors.text2),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        ],
        if (summary.tripCount == 0) ...[
          const SizedBox(height: 22),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'Noch keine Fahrten in diesem Zeitraum geloggt.',
                style: TextStyle(fontSize: 13, color: colors.text3),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
