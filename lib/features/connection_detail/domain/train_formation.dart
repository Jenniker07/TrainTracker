/// A single wagon within a train formation (Wagenreihung, spec 4.3).
///
/// Not wired up yet — spec section 8 places Wagenreihung in its own
/// step, sourced from the CH Train Formation Service / DE Fahrzeug-
/// reihenfolge API. Spec 4.3 forbids estimated/placeholder sector data
/// ("keine geschätzten Sektorangaben"), so this must never be fed with
/// mock data in the live app; it exists so [TrainFormationView] has a
/// real model to render once that API is connected.
class TrainFormationWagon {
  const TrainFormationWagon({
    required this.number,
    required this.wagonClass,
    required this.sector,
    required this.occupancy,
    this.note,
  });

  final String number;
  final WagonClass wagonClass;
  final String sector;
  final Occupancy occupancy;
  final String? note;
}

enum WagonClass { first, second, restaurant }

enum Occupancy { low, medium, high }
