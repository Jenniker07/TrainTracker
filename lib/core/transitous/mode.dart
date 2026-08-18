/// Transport modes as returned by the MOTIS `/api/v1/geocode` endpoint
/// (`Mode` schema, OpenAPI v2.10.2).
enum Mode {
  walk,
  bike,
  rental,
  car,
  carParking,
  carDropoff,
  odm,
  rideSharing,
  flex,
  debugBusRoute,
  debugRailwayRoute,
  debugFerryRoute,
  transit,
  tram,
  subway,
  ferry,
  airplane,
  bus,
  coach,
  rail,
  highspeedRail,
  longDistance,
  nightRail,
  regionalFastRail,
  regionalRail,
  suburban,
  funicular,
  aerialLift,
  other,
  arealLift,
  metro,
  cableCar;

  static Mode? fromJson(String value) {
    for (final mode in Mode.values) {
      if (mode.apiName == value) return mode;
    }
    return null;
  }

  /// The exact string value used on the wire (`Mode` schema, OpenAPI v2.10.2).
  String get apiName => switch (this) {
        Mode.walk => 'WALK',
        Mode.bike => 'BIKE',
        Mode.rental => 'RENTAL',
        Mode.car => 'CAR',
        Mode.carParking => 'CAR_PARKING',
        Mode.carDropoff => 'CAR_DROPOFF',
        Mode.odm => 'ODM',
        Mode.rideSharing => 'RIDE_SHARING',
        Mode.flex => 'FLEX',
        Mode.debugBusRoute => 'DEBUG_BUS_ROUTE',
        Mode.debugRailwayRoute => 'DEBUG_RAILWAY_ROUTE',
        Mode.debugFerryRoute => 'DEBUG_FERRY_ROUTE',
        Mode.transit => 'TRANSIT',
        Mode.tram => 'TRAM',
        Mode.subway => 'SUBWAY',
        Mode.ferry => 'FERRY',
        Mode.airplane => 'AIRPLANE',
        Mode.bus => 'BUS',
        Mode.coach => 'COACH',
        Mode.rail => 'RAIL',
        Mode.highspeedRail => 'HIGHSPEED_RAIL',
        Mode.longDistance => 'LONG_DISTANCE',
        Mode.nightRail => 'NIGHT_RAIL',
        Mode.regionalFastRail => 'REGIONAL_FAST_RAIL',
        Mode.regionalRail => 'REGIONAL_RAIL',
        Mode.suburban => 'SUBURBAN',
        Mode.funicular => 'FUNICULAR',
        Mode.aerialLift => 'AERIAL_LIFT',
        Mode.other => 'OTHER',
        Mode.arealLift => 'AREAL_LIFT',
        Mode.metro => 'METRO',
        Mode.cableCar => 'CABLE_CAR',
      };
}
