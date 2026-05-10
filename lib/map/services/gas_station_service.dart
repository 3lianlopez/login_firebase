import 'package:flutter/material.dart';
import 'package:login_firebase/map/models/gas_station_model.dart';

/// Servicio de gasolineras.
/// Actualmente devuelve datos mock; sustitúyelo por llamadas reales a tu API
/// (p. ej. la API pública del MINCOTUR o Google Places).
class GasStationService {
  Future<List<GasStation>> fetchNearbyStations({
    double radiusKm = 5.0,
    required double lat,
    required double lng,
  }) async {
    // Simula latencia de red
    await Future.delayed(const Duration(milliseconds: 800));

    // ── Datos mock ────────────────────────────────────────────────────────────
    return [
      GasStation(
        id: '1',
        name: 'CEPSA',
        address: 'Calle Princesa, 89',
        distanceKm: 0.45,
        isOpen24h: true,
        price95: 1.479,
        latitude: 40.4320,
        longitude: -3.7110,
        brandColor: const Color(0xFFE31E24),
      ),
      GasStation(
        id: '2',
        name: 'REPSOL',
        address: 'Paseo de la Castellana, 154',
        distanceKm: 0.65,
        isOpen24h: true,
        price95: 1.499,
        latitude: 40.4360,
        longitude: -3.6920,
        brandColor: const Color(0xFFFF6600),
      ),
      GasStation(
        id: '3',
        name: 'BP',
        address: 'Av. de la Memoria, 35',
        distanceKm: 1.2,
        isOpen24h: true,
        price95: 1.549,
        latitude: 40.4280,
        longitude: -3.7250,
        brandColor: const Color(0xFF006600),
      ),
      GasStation(
        id: '4',
        name: 'BALLENOIL',
        address: 'Calle Sinesio Delgado, 4',
        distanceKm: 1.4,
        isOpen24h: true,
        price95: 1.569,
        latitude: 40.4410,
        longitude: -3.7050,
        brandColor: const Color(0xFF005BAC),
      ),
      GasStation(
        id: '5',
        name: 'SHELL',
        address: 'Av. Valladolid, 18',
        distanceKm: 1.6,
        isOpen24h: true,
        price95: 1.589,
        latitude: 40.4250,
        longitude: -3.7180,
        brandColor: const Color(0xFFFFCC00),
      ),
    ];
  }
}
