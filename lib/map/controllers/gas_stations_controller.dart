import 'package:login_firebase/map/models/gas_station_model.dart';
import 'package:login_firebase/map/services/gas_station_service.dart';
import 'package:riverpod/legacy.dart';

class GasStationsController extends StateNotifier<GasStationsState> {
  GasStationsController(this._service) : super(GasStationsState.initial()) {
    loadStations();
  }

  final GasStationService _service;

  static const double _userLat = 40.4300;
  static const double _userLng = -3.7050;

  // ─────────────────────────────────────────────
  // LOAD STATIONS
  // ─────────────────────────────────────────────

  Future<void> loadStations() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final stations = await _service.fetchNearbyStations(
        lat: _userLat,
        lng: _userLng,
      );

      state = state.copyWith(stations: stations, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error cargando gasolineras',
      );
    }
  }

  // ─────────────────────────────────────────────
  // FILTERS
  // ─────────────────────────────────────────────

  void setFilter(GasStationFilter filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  // ─────────────────────────────────────────────
  // FAVORITES
  // ─────────────────────────────────────────────

  void toggleFavorite(String stationId) {
    final updatedStations = state.stations.map((station) {
      if (station.id == stationId) {
        return station.copyWith(isFavorite: !station.isFavorite);
      }

      return station;
    }).toList();

    state = state.copyWith(stations: updatedStations);
  }

  // ─────────────────────────────────────────────
  // REFRESH
  // ─────────────────────────────────────────────

  Future<void> refresh() async {
    await loadStations();
  }
}
