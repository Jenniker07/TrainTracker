import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/transitous/itinerary.dart';
import '../../../core/transitous/plan_response.dart';
import '../../../core/transitous/routing_repository.dart';
import '../../search/application/search_form_controller.dart';
import '../../search/application/search_providers.dart';
import '../../search/domain/search_form_state.dart';
import '../domain/traffic_category_mode_mapping.dart';
import 'plan_results_state.dart';

final routingRepositoryProvider = Provider<RoutingRepository>((ref) {
  return RoutingRepository(ref.watch(transitousClientProvider));
});

/// The itinerary the user tapped in the Verbindungsliste, so the
/// Verbindungsdetail route (which only carries the itinerary id in its
/// path) can display it without re-fetching or re-encoding the full
/// itinerary into the URL.
class SelectedItineraryController extends Notifier<Itinerary?> {
  @override
  Itinerary? build() => null;

  void select(Itinerary itinerary) => state = itinerary;
}

final selectedItineraryProvider =
    NotifierProvider<SelectedItineraryController, Itinerary?>(
  SelectedItineraryController.new,
);

class PlanResultsController extends AsyncNotifier<PlanResultsState> {
  @override
  Future<PlanResultsState> build() async {
    // Watching only the token (not the whole form state) means this
    // doesn't refetch on every keystroke while the user is still editing
    // the search form, but does refetch whenever "Suchen" is pressed
    // again — even if the results screen was never unmounted in between
    // (e.g. the search tab keeps its navigator stack alive).
    ref.watch(searchFormProvider.select((s) => s.searchToken));
    final formState = ref.read(searchFormProvider);
    final response = await _fetch(formState);
    return PlanResultsState(
      itineraries: response.itineraries,
      previousPageCursor: response.previousPageCursor,
      nextPageCursor: response.nextPageCursor,
    );
  }

  Future<PlanResponse> _fetch(
    SearchFormState formState, {
    String? pageCursor,
  }) {
    final repository = ref.read(routingRepositoryProvider);
    final from = formState.from;
    final to = formState.to;
    if (from == null || to == null) {
      throw StateError('Von/Bis müssen gesetzt sein.');
    }
    return repository.plan(
      fromPlace: from.id,
      toPlace: to.id,
      viaPlace: formState.via?.id,
      time: formState.dateTime ?? DateTime.now(),
      arriveBy: formState.timeMode == TimeMode.arrival,
      transitModes: formState.selectedCategories.isEmpty
          ? null
          : modesForCategories(formState.selectedCategories),
      additionalTransferTime: formState.transferSpeed.surcharge,
      pageCursor: pageCursor,
    );
  }

  Future<void> loadNext() async {
    final current = state.value;
    if (current == null ||
        current.loadingNext ||
        current.nextPageCursor == null) {
      return;
    }
    state = AsyncData(current.copyWith(loadingNext: true));
    final response = await _fetch(
      ref.read(searchFormProvider),
      pageCursor: current.nextPageCursor,
    );
    final updated = state.value ?? current;
    state = AsyncData(
      updated.copyWith(
        itineraries: [...updated.itineraries, ...response.itineraries],
        nextPageCursor: () => response.nextPageCursor,
        loadingNext: false,
      ),
    );
  }

  Future<void> loadPrevious() async {
    final current = state.value;
    if (current == null ||
        current.loadingPrevious ||
        current.previousPageCursor == null) {
      return;
    }
    state = AsyncData(current.copyWith(loadingPrevious: true));
    final response = await _fetch(
      ref.read(searchFormProvider),
      pageCursor: current.previousPageCursor,
    );
    final updated = state.value ?? current;
    state = AsyncData(
      updated.copyWith(
        itineraries: [...response.itineraries, ...updated.itineraries],
        previousPageCursor: () => response.previousPageCursor,
        loadingPrevious: false,
      ),
    );
  }
}

final planResultsProvider =
    AsyncNotifierProvider.autoDispose<PlanResultsController, PlanResultsState>(
  PlanResultsController.new,
);
