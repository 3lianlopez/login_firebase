import 'gas_station_model.dart';

class GasStationsState {
  final bool isLoading;
  final String? error;
  final List<GasStation> stations;
  final GasStationFilter selectedFilter;

  const GasStationsState({
    required this.isLoading,
    required this.error,
    required this.stations,
    required this.selectedFilter,
  });

  factory GasStationsState.initial() {
    return GasStationsState(
      isLoading: false,
      error: null,
      stations: [],
      selectedFilter: GasStationFilter.all,
    );
  }

  GasStationsState copyWith({
    bool? isLoading,
    String? error,
    List<GasStation>? stations,
    GasStationFilter? selectedFilter,
  }) {
    return GasStationsState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      stations: stations ?? this.stations,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }
}
