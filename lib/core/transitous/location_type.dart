/// Location type as returned by the MOTIS `/api/v1/geocode` endpoint
/// (`LocationType` schema, OpenAPI v2.10.2).
enum LocationType {
  address,
  place,
  stop;

  static LocationType fromJson(String value) => switch (value) {
        'ADDRESS' => LocationType.address,
        'PLACE' => LocationType.place,
        'STOP' => LocationType.stop,
        _ => throw ArgumentError('Unknown LocationType: $value'),
      };

  String toJson() => switch (this) {
        LocationType.address => 'ADDRESS',
        LocationType.place => 'PLACE',
        LocationType.stop => 'STOP',
      };
}
