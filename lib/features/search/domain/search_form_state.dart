import '../../../app/traffic_category.dart';
import '../../../core/transfer_speed.dart';
import '../../../core/transitous/geocode_match.dart';

enum TimeMode { departure, arrival }

class SearchFormState {
  const SearchFormState({
    this.from,
    this.to,
    this.via,
    this.viaExpanded = false,
    this.timeMode = TimeMode.departure,
    this.dateTime,
    this.selectedCategories = const {},
    this.transferSpeed = TransferSpeed.normal,
  });

  /// null means "Jetzt" (now).
  final GeocodeMatch? from;
  final GeocodeMatch? to;
  final GeocodeMatch? via;
  final bool viaExpanded;
  final TimeMode timeMode;
  final DateTime? dateTime;
  final Set<TrafficCategory> selectedCategories;
  final TransferSpeed transferSpeed;

  bool get isNow => dateTime == null;

  SearchFormState copyWith({
    GeocodeMatch? Function()? from,
    GeocodeMatch? Function()? to,
    GeocodeMatch? Function()? via,
    bool? viaExpanded,
    TimeMode? timeMode,
    DateTime? Function()? dateTime,
    Set<TrafficCategory>? selectedCategories,
    TransferSpeed? transferSpeed,
  }) {
    return SearchFormState(
      from: from != null ? from() : this.from,
      to: to != null ? to() : this.to,
      via: via != null ? via() : this.via,
      viaExpanded: viaExpanded ?? this.viaExpanded,
      timeMode: timeMode ?? this.timeMode,
      dateTime: dateTime != null ? dateTime() : this.dateTime,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      transferSpeed: transferSpeed ?? this.transferSpeed,
    );
  }
}
