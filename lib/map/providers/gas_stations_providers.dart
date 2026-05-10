import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_firebase/map/controllers/gas_stations_controller.dart';
import 'package:login_firebase/map/models/gas_station_model.dart';
import 'package:login_firebase/map/services/gas_station_service.dart';
import 'package:riverpod/legacy.dart';

/// Proveedor del servicio (singleton).
final gasStationServiceProvider = Provider<GasStationService>(
  (_) => GasStationService(),
);

/// Proveedor principal del controlador + estado.
final gasStationsControllerProvider =
    StateNotifierProvider<GasStationsController, GasStationsState>(
      (ref) => GasStationsController(ref.read(gasStationServiceProvider)),
    );
