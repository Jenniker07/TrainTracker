import 'mode.dart';
import 'place.dart';

/// A single leg of an [Itinerary] (`Leg` schema, OpenAPI v2.10.2).
class Leg {
  Leg({
    required this.mode,
    required this.from,
    required this.to,
    required this.duration,
    required this.startTime,
    required this.endTime,
    required this.scheduledStartTime,
    required this.scheduledEndTime,
    required this.realTime,
    this.headsign,
    this.routeShortName,
    this.tripShortName,
    this.displayName,
    this.agencyName,
    this.cancelled,
    this.intermediateStops = const [],
    this.legGeometryPoints,
  });

  factory Leg.fromJson(Map<String, dynamic> json) {
    final legGeometry = json['legGeometry'] as Map<String, dynamic>?;
    return Leg(
      mode: Mode.fromJson(json['mode'] as String) ?? Mode.other,
      from: Place.fromJson(json['from'] as Map<String, dynamic>),
      to: Place.fromJson(json['to'] as Map<String, dynamic>),
      duration: json['duration'] as int,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      scheduledStartTime: DateTime.parse(json['scheduledStartTime'] as String),
      scheduledEndTime: DateTime.parse(json['scheduledEndTime'] as String),
      realTime: json['realTime'] as bool,
      headsign: json['headsign'] as String?,
      routeShortName: json['routeShortName'] as String?,
      tripShortName: json['tripShortName'] as String?,
      displayName: json['displayName'] as String?,
      agencyName: json['agencyName'] as String?,
      cancelled: json['cancelled'] as bool?,
      intermediateStops: (json['intermediateStops'] as List<dynamic>?)
              ?.map((e) => Place.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      legGeometryPoints: legGeometry?['points'] as String?,
    );
  }

  final Mode mode;
  final Place from;
  final Place to;
  final int duration;
  final DateTime startTime;
  final DateTime endTime;
  final DateTime scheduledStartTime;
  final DateTime scheduledEndTime;
  final bool realTime;
  final String? headsign;
  final String? routeShortName;
  final String? tripShortName;
  final String? displayName;
  final String? agencyName;
  final bool? cancelled;
  final List<Place> intermediateStops;

  /// The encoded polyline from MOTIS's `legGeometry.points`, precision 6
  /// (OpenTripPlanner convention — Google's own polyline algorithm uses
  /// precision 5; see `polyline_codec.dart`). This is MOTIS's own
  /// routing geometry, which already follows the rail/road network, not
  /// a straight line between [from] and [to] — spec 4.5's "vorhandene
  /// GTFS-Shapes verwenden" is satisfied directly by this field, no
  /// separate OSM-snapping step needed when it's present.
  final String? legGeometryPoints;

  bool get isTransit => mode != Mode.walk &&
      mode != Mode.bike &&
      mode != Mode.car &&
      mode != Mode.rental;

  Duration get departureDelay => startTime.difference(scheduledStartTime);
  Duration get arrivalDelay => endTime.difference(scheduledEndTime);

  /// e.g. "IC 723" for the traffic-category legend (spec section 3).
  String get shortLabel {
    if (displayName != null && displayName!.isNotEmpty) return displayName!;
    final route = routeShortName ?? tripShortName ?? '';
    return route;
  }
}
