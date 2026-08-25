import 'leg.dart';

/// Whether [leg] should be rendered as its own segment in a
/// connection-timeline bar (spec 3: "Fusswege: grau gestrichelt").
///
/// MOTIS sometimes inserts a same-stop "buffer" leg — identical from/to,
/// e.g. the access/interchange time at the very first station of the
/// itinerary — that isn't a walk the traveler actually needs to make.
/// Those are filtered out rather than drawn as a footpath; their time
/// still counts toward the itinerary's total duration, it's just not
/// broken out as a visible timeline segment.
bool isDisplayableLeg(Leg leg) =>
    leg.isTransit || leg.from.name != leg.to.name;
