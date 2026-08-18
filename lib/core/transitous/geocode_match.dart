import 'location_type.dart';
import 'mode.dart';

/// Administrative area attached to a [GeocodeMatch]
/// (`Area` schema, OpenAPI v2.10.2).
class GeocodeArea {
  GeocodeArea({
    required this.name,
    required this.adminLevel,
    required this.matched,
    this.unique,
    this.default_,
  });

  factory GeocodeArea.fromJson(Map<String, dynamic> json) {
    return GeocodeArea(
      name: json['name'] as String,
      adminLevel: (json['adminLevel'] as num).toDouble(),
      matched: json['matched'] as bool,
      unique: json['unique'] as bool?,
      default_: json['default'] as bool?,
    );
  }

  final String name;
  final double adminLevel;
  final bool matched;
  final bool? unique;
  final bool? default_;
}

/// A single result of the MOTIS `/api/v1/geocode` endpoint
/// (`Match` schema, OpenAPI v2.10.2).
class GeocodeMatch {
  GeocodeMatch({
    required this.type,
    required this.name,
    required this.id,
    required this.lat,
    required this.lon,
    required this.areas,
    required this.score,
    this.category,
    this.level,
    this.street,
    this.houseNumber,
    this.country,
    this.zip,
    this.tz,
    this.modes,
    this.importance,
  });

  factory GeocodeMatch.fromJson(Map<String, dynamic> json) {
    return GeocodeMatch(
      type: LocationType.fromJson(json['type'] as String),
      name: json['name'] as String,
      id: json['id'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      areas: (json['areas'] as List<dynamic>)
          .map((e) => GeocodeArea.fromJson(e as Map<String, dynamic>))
          .toList(),
      score: (json['score'] as num).toDouble(),
      category: json['category'] as String?,
      level: (json['level'] as num?)?.toDouble(),
      street: json['street'] as String?,
      houseNumber: json['houseNumber'] as String?,
      country: json['country'] as String?,
      zip: json['zip'] as String?,
      tz: json['tz'] as String?,
      modes: (json['modes'] as List<dynamic>?)
          ?.map((e) => Mode.fromJson(e as String))
          .whereType<Mode>()
          .toList(),
      importance: (json['importance'] as num?)?.toDouble(),
    );
  }

  final LocationType type;
  final String name;
  final String id;
  final double lat;
  final double lon;
  final List<GeocodeArea> areas;
  final double score;
  final String? category;
  final double? level;
  final String? street;
  final String? houseNumber;
  final String? country;
  final String? zip;
  final String? tz;
  final List<Mode>? modes;
  final double? importance;

  /// Area name to show as a subtitle next to [name], for disambiguation.
  String? get areaLabel {
    final defaultArea = areas.where((a) => a.default_ == true).firstOrNull;
    return defaultArea?.name ?? areas.firstOrNull?.name;
  }
}

extension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
