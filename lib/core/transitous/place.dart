/// A location within an itinerary leg (`Place` schema, OpenAPI v2.10.2).
class Place {
  Place({
    required this.name,
    required this.lat,
    required this.lon,
    this.stopId,
    this.arrival,
    this.departure,
    this.scheduledArrival,
    this.scheduledDeparture,
    this.track,
    this.scheduledTrack,
    this.cancelled,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      name: json['name'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      stopId: json['stopId'] as String?,
      arrival: json['arrival'] != null
          ? DateTime.parse(json['arrival'] as String)
          : null,
      departure: json['departure'] != null
          ? DateTime.parse(json['departure'] as String)
          : null,
      scheduledArrival: json['scheduledArrival'] != null
          ? DateTime.parse(json['scheduledArrival'] as String)
          : null,
      scheduledDeparture: json['scheduledDeparture'] != null
          ? DateTime.parse(json['scheduledDeparture'] as String)
          : null,
      track: json['track'] as String?,
      scheduledTrack: json['scheduledTrack'] as String?,
      cancelled: json['cancelled'] as bool?,
    );
  }

  final String name;
  final double lat;
  final double lon;
  final String? stopId;
  final DateTime? arrival;
  final DateTime? departure;
  final DateTime? scheduledArrival;
  final DateTime? scheduledDeparture;
  final String? track;
  final String? scheduledTrack;
  final bool? cancelled;
}
