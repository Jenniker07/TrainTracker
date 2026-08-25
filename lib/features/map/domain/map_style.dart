/// Vector tile style for the Karte (spec 4.5).
///
/// The project owner's decision was to use MOTIS-provided vector tiles
/// rather than a self-hosted style, but no MOTIS tile endpoint is
/// confirmed anywhere in this codebase or its docs — the only verified
/// MOTIS surface is the `/v6/plan` routing endpoint. Until that's
/// confirmed (or a provider is chosen), this points at OpenFreeMap's
/// public, no-signup, no-API-key "Liberty" style — real street/building
/// detail and labels (closer to Apple/Google Maps' look) rather than
/// MapLibre's bare demo style. Swap this URL once MOTIS tile serving is
/// confirmed or denied, or if a different free style/provider is
/// preferred (OpenFreeMap also ships "bright" and "positron").
const String mapStyleUrl = 'https://tiles.openfreemap.org/styles/liberty';
