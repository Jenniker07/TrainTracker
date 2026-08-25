import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../../../app/app_colors.dart';
import '../../../app/traffic_category.dart';
import '../../../core/journey/journey_leg_mode.dart';
import '../../../core/journey/journey_with_legs.dart';
import '../../../core/journey/polyline_codec.dart' as codec;
import '../application/map_providers.dart';
import '../domain/map_style.dart';

const _weekdayNames = [
  'Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', 'Samstag', 'Sonntag',
];

// Roughly centers Switzerland when there are no journeys to fit bounds to.
const _defaultCamera = CameraPosition(target: LatLng(46.8182, 8.2275), zoom: 7);

/// Karte (spec 4.5): a single day's logged journeys, colored by traffic
/// category. Routes are drawn from each leg's stored `legPolyline`
/// (`JourneyRepository._normalizeGeometry`, sourced from MOTIS's own
/// `legGeometry` — already rail/road-following, not a straight line;
/// spec 4.5's "vorhandene GTFS-Shapes verwenden"). Legs without stored
/// geometry (e.g. hand-seeded test data, or older rows from before this
/// was wired up) fall back to a straight line between endpoints.
///
/// One known interim gap: the tile style is a free public style, not
/// MOTIS's own tiles — no MOTIS tile endpoint is confirmed to exist
/// anywhere in this codebase (see `map_style.dart`).
class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  MapLibreMapController? _controller;
  bool _styleLoaded = false;

  String _dateLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (date == today) return 'Heute';
    if (date == today.add(const Duration(days: 1))) return 'Morgen';
    if (date == today.subtract(const Duration(days: 1))) return 'Gestern';
    return '${_weekdayNames[date.weekday - 1]}, '
        '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  Future<void> _drawRoutes(List<JourneyWithLegs> entries, Brightness brightness) async {
    final controller = _controller;
    if (controller == null || !_styleLoaded) return;
    await controller.clearLines();

    final points = <LatLng>[];
    for (final entry in entries) {
      for (final leg in entry.legs) {
        if (!isTransitJourneyLeg(leg)) continue;
        final storedPolyline = leg.legPolyline;
        final geometry = storedPolyline != null
            ? codec
                .decodePolyline(storedPolyline)
                .map((p) => LatLng(p.lat, p.lon))
                .toList()
            : [LatLng(leg.fromLat, leg.fromLon), LatLng(leg.toLat, leg.toLon)];
        points.addAll(geometry);
        final category = leg.trafficCategory != null
            ? TrafficCategory.values.byName(leg.trafficCategory!)
            : null;
        final color = category?.resolve(brightness) ?? const Color(0xFF8A8A8A);

        // Casing first (contrasting contour, spec 3), then the colored
        // core line on top.
        await controller.addLine(LineOptions(
          geometry: geometry,
          lineColor: _hex(brightness == Brightness.dark ? Colors.black : Colors.white),
          lineWidth: 6,
        ));
        await controller.addLine(LineOptions(
          geometry: geometry,
          lineColor: _hex(color),
          lineWidth: 3,
        ));
      }
    }

    if (points.isEmpty) return;
    var minLat = points.first.latitude, maxLat = points.first.latitude;
    var minLon = points.first.longitude, maxLon = points.first.longitude;
    for (final point in points) {
      minLat = minLat < point.latitude ? minLat : point.latitude;
      maxLat = maxLat > point.latitude ? maxLat : point.latitude;
      minLon = minLon < point.longitude ? minLon : point.longitude;
      maxLon = maxLon > point.longitude ? maxLon : point.longitude;
    }
    await controller.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(
        southwest: LatLng(minLat, minLon),
        northeast: LatLng(maxLat, maxLon),
      ),
      left: 40,
      top: 40,
      right: 40,
      bottom: 40,
    ));
  }

  Future<void> _focusOnJourney(JourneyWithLegs entry) async {
    final controller = _controller;
    if (controller == null) return;
    final points = <LatLng>[];
    for (final leg in entry.legs) {
      if (!isTransitJourneyLeg(leg)) continue;
      final storedPolyline = leg.legPolyline;
      final geometry = storedPolyline != null
          ? codec.decodePolyline(storedPolyline).map((p) => LatLng(p.lat, p.lon)).toList()
          : [LatLng(leg.fromLat, leg.fromLon), LatLng(leg.toLat, leg.toLon)];
      points.addAll(geometry);
    }
    if (points.isEmpty) return;
    var minLat = points.first.latitude, maxLat = points.first.latitude;
    var minLon = points.first.longitude, maxLon = points.first.longitude;
    for (final point in points) {
      minLat = minLat < point.latitude ? minLat : point.latitude;
      maxLat = maxLat > point.latitude ? maxLat : point.latitude;
      minLon = minLon < point.longitude ? minLon : point.longitude;
      maxLon = maxLon > point.longitude ? maxLon : point.longitude;
    }
    await controller.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(
        southwest: LatLng(minLat, minLon),
        northeast: LatLng(maxLat, maxLon),
      ),
      left: 40,
      top: 40,
      right: 40,
      bottom: 260,
    ));
  }

  String _hex(Color color) {
    int channel(double v) => (v * 255).round().clamp(0, 255);
    final r = channel(color.r).toRadixString(16).padLeft(2, '0');
    final g = channel(color.g).toRadixString(16).padLeft(2, '0');
    final b = channel(color.b).toRadixString(16).padLeft(2, '0');
    return '#$r$g$b';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final brightness = Theme.of(context).brightness;
    final selectedDate = ref.watch(selectedMapDateProvider);
    final journeysAsync = ref.watch(mapJourneysProvider);

    ref.listen(mapJourneysProvider, (previous, next) {
      final entries = next.value;
      if (entries != null) _drawRoutes(entries, brightness);
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => ref.read(selectedMapDateProvider.notifier).shift(-1),
                    icon: const Icon(Icons.chevron_left),
                    color: colors.text2,
                  ),
                  Expanded(
                    child: Text(
                      _dateLabel(selectedDate),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: colors.text,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => ref.read(selectedMapDateProvider.notifier).shift(1),
                    icon: const Icon(Icons.chevron_right),
                    color: colors.text2,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  MapLibreMap(
                    styleString: mapStyleUrl,
                    initialCameraPosition: _defaultCamera,
                    onMapCreated: (controller) => _controller = controller,
                    onStyleLoadedCallback: () {
                      _styleLoaded = true;
                      final entries = journeysAsync.value;
                      if (entries != null) _drawRoutes(entries, brightness);
                    },
                  ),
                  _JourneyListSheet(
                    entries: journeysAsync.value ?? const [],
                    loading: journeysAsync.isLoading,
                    onTap: _focusOnJourney,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Draggable bottom sheet listing the day's journeys (spec 4.5: Karte
/// doubles as the Fahrtenlog) — pull it up to browse, tap an entry to
/// focus the map on that journey's route.
class _JourneyListSheet extends StatelessWidget {
  const _JourneyListSheet({
    required this.entries,
    required this.loading,
    required this.onTap,
  });

  final List<JourneyWithLegs> entries;
  final bool loading;
  final ValueChanged<JourneyWithLegs> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DraggableScrollableSheet(
      initialChildSize: 0.16,
      minChildSize: 0.1,
      maxChildSize: 0.7,
      snap: true,
      snapSizes: const [0.16, 0.45, 0.7],
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 12),
            ],
          ),
          child: ListView(
            controller: scrollController,
            padding: EdgeInsets.zero,
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 8),
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.line,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
                child: Text(
                  loading
                      ? 'Fahrten werden geladen …'
                      : entries.isEmpty
                          ? 'Keine Fahrten an diesem Tag'
                          : '${entries.length} Fahrt${entries.length == 1 ? '' : 'en'}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.text2,
                  ),
                ),
              ),
              for (final entry in entries) _JourneyListRow(entry: entry, onTap: () => onTap(entry)),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}

class _JourneyListRow extends StatelessWidget {
  const _JourneyListRow({required this.entry, required this.onTap});

  final JourneyWithLegs entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final brightness = Theme.of(context).brightness;
    final journey = entry.journey;
    final transitLegs = entry.legs.where(isTransitJourneyLeg).toList();
    final firstCategoryName = transitLegs.isNotEmpty ? transitLegs.first.trafficCategory : null;
    final category = firstCategoryName != null ? TrafficCategory.values.byName(firstCategoryName) : null;
    final color = category?.resolve(brightness) ?? colors.text3;
    final totalKm = transitLegs.fold<double>(0, (sum, leg) => sum + (leg.distanceMeters ?? 0)) / 1000;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 34,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_formatTime(journey.baselineDeparture)} · ${journey.originName} → ${journey.destinationName}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: colors.text),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    totalKm > 0 ? '${totalKm.toStringAsFixed(0)} km' : 'Distanz unbekannt',
                    style: TextStyle(fontSize: 12, color: colors.text2),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: colors.text3),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }
}
