import 'leg.dart';

/// A single connection option (`Itinerary` schema, OpenAPI v2.10.2).
class Itinerary {
  Itinerary({
    required this.id,
    required this.duration,
    required this.startTime,
    required this.endTime,
    required this.transfers,
    required this.legs,
  });

  factory Itinerary.fromJson(Map<String, dynamic> json) {
    return Itinerary(
      id: json['id'] as String,
      duration: json['duration'] as int,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      transfers: json['transfers'] as int,
      legs: (json['legs'] as List<dynamic>)
          .map((e) => Leg.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  final String id;
  final int duration;
  final DateTime startTime;
  final DateTime endTime;
  final int transfers;
  final List<Leg> legs;

  List<Leg> get transitLegs => legs.where((l) => l.isTransit).toList();

  Leg? get firstTransitLeg =>
      transitLegs.isEmpty ? null : transitLegs.first;
}
