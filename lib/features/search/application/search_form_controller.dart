import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/traffic_category.dart';
import '../../../core/settings/settings_providers.dart';
import '../../../core/transfer_speed.dart';
import '../../../core/transitous/geocode_match.dart';
import '../domain/search_form_state.dart';

class SearchFormController extends Notifier<SearchFormState> {
  @override
  SearchFormState build() =>
      SearchFormState(transferSpeed: ref.watch(defaultTransferSpeedProvider));

  void setFrom(GeocodeMatch? stop) =>
      state = state.copyWith(from: () => stop);

  void setTo(GeocodeMatch? stop) => state = state.copyWith(to: () => stop);

  void setVia(GeocodeMatch? stop) => state = state.copyWith(via: () => stop);

  void toggleViaExpanded() =>
      state = state.copyWith(viaExpanded: !state.viaExpanded);

  void swapFromTo() {
    state = state.copyWith(from: () => state.to, to: () => state.from);
  }

  void setTimeMode(TimeMode mode) => state = state.copyWith(timeMode: mode);

  void setDateTime(DateTime? dateTime) =>
      state = state.copyWith(dateTime: () => dateTime);

  void setNow() => state = state.copyWith(dateTime: () => null);

  void toggleCategory(TrafficCategory category) {
    final updated = {...state.selectedCategories};
    if (!updated.remove(category)) updated.add(category);
    state = state.copyWith(selectedCategories: updated);
  }

  void setTransferSpeed(TransferSpeed speed) =>
      state = state.copyWith(transferSpeed: speed);

  void submitSearch() =>
      state = state.copyWith(searchToken: state.searchToken + 1);
}

final searchFormProvider =
    NotifierProvider<SearchFormController, SearchFormState>(
  SearchFormController.new,
);
