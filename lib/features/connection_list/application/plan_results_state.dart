import '../../../core/transitous/itinerary.dart';

class PlanResultsState {
  const PlanResultsState({
    required this.itineraries,
    this.previousPageCursor,
    this.nextPageCursor,
    this.loadingNext = false,
    this.loadingPrevious = false,
  });

  final List<Itinerary> itineraries;
  final String? previousPageCursor;
  final String? nextPageCursor;
  final bool loadingNext;
  final bool loadingPrevious;

  PlanResultsState copyWith({
    List<Itinerary>? itineraries,
    String? Function()? previousPageCursor,
    String? Function()? nextPageCursor,
    bool? loadingNext,
    bool? loadingPrevious,
  }) {
    return PlanResultsState(
      itineraries: itineraries ?? this.itineraries,
      previousPageCursor: previousPageCursor != null
          ? previousPageCursor()
          : this.previousPageCursor,
      nextPageCursor:
          nextPageCursor != null ? nextPageCursor() : this.nextPageCursor,
      loadingNext: loadingNext ?? this.loadingNext,
      loadingPrevious: loadingPrevious ?? this.loadingPrevious,
    );
  }
}
