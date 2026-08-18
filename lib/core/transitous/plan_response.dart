import 'itinerary.dart';

/// Response of the MOTIS `/api/v6/plan` endpoint (spec section 4.2 data
/// source), reduced to the fields the Verbindungsliste needs.
class PlanResponse {
  PlanResponse({
    required this.itineraries,
    this.previousPageCursor,
    this.nextPageCursor,
  });

  factory PlanResponse.fromJson(Map<String, dynamic> json) {
    return PlanResponse(
      itineraries: (json['itineraries'] as List<dynamic>)
          .map((e) => Itinerary.fromJson(e as Map<String, dynamic>))
          .toList(),
      previousPageCursor: json['previousPageCursor'] as String?,
      nextPageCursor: json['nextPageCursor'] as String?,
    );
  }

  final List<Itinerary> itineraries;
  final String? previousPageCursor;
  final String? nextPageCursor;
}
