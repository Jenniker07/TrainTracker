import '../database/app_database.dart';

/// One logged [Journey] and its actual legs — the shared unit consumed
/// by Statistik (spec 4.6) and Karte (spec 4.5).
class JourneyWithLegs {
  const JourneyWithLegs(this.journey, this.legs);

  final Journey journey;
  final List<JourneyLeg> legs;
}
