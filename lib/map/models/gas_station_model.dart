import 'package:flutter/material.dart';

enum GasStationFilter { all, cheapest, nearest, openNow, favorites }

class GasStation {
  final String id;
  final String name;
  final String address;
  final double distanceKm;
  final bool isOpen24h;
  final double price95; // Gasolina 95 €/l
  final bool isFavorite;
  final double latitude;
  final double longitude;
  final Color brandColor;
  final String? logoUrl; // URL de red o null para usar avatar con inicial

  const GasStation({
    required this.id,
    required this.name,
    required this.address,
    required this.distanceKm,
    required this.isOpen24h,
    required this.price95,
    this.isFavorite = false,
    required this.latitude,
    required this.longitude,
    required this.brandColor,
    this.logoUrl,
  });

  GasStation copyWith({bool? isFavorite, double? price95}) {
    return GasStation(
      id: id,
      name: name,
      address: address,
      distanceKm: distanceKm,
      isOpen24h: isOpen24h,
      price95: price95 ?? this.price95,
      isFavorite: isFavorite ?? this.isFavorite,
      latitude: latitude,
      longitude: longitude,
      brandColor: brandColor,
      logoUrl: logoUrl,
    );
  }

  /// Distancia formateada: "450 m" o "1,2 km"
  String get formattedDistance {
    if (distanceKm < 1.0) {
      return '${(distanceKm * 1000).round()} m';
    }
    return '${distanceKm.toStringAsFixed(1).replaceAll('.', ',')} km';
  }

  /// Precio formateado: "1,479 €/l"
  String get formattedPrice {
    final formatted = price95.toStringAsFixed(3).replaceAll('.', ',');
    return '$formatted €/l';
  }
}

class GasStationsState {
  final List<GasStation> stations;
  final GasStationFilter selectedFilter;
  final bool isLoading;
  final String? error;

  const GasStationsState({
    required this.stations,
    required this.selectedFilter,
    required this.isLoading,
    this.error,
  });

  factory GasStationsState.initial() => const GasStationsState(
    stations: [],
    selectedFilter: GasStationFilter.cheapest,
    isLoading: true,
  );

  GasStationsState copyWith({
    List<GasStation>? stations,
    GasStationFilter? selectedFilter,
    bool? isLoading,
    String? error,
  }) {
    return GasStationsState(
      stations: stations ?? this.stations,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  /// Devuelve las estaciones ordenadas según el filtro activo.
  List<GasStation> get filteredStations {
    switch (selectedFilter) {
      case GasStationFilter.cheapest:
        final sorted = [...stations]
          ..sort((a, b) => a.price95.compareTo(b.price95));
        return sorted;
      case GasStationFilter.nearest:
        final sorted = [...stations]
          ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
        return sorted;
      case GasStationFilter.openNow:
        return stations.where((s) => s.isOpen24h).toList();
      case GasStationFilter.favorites:
        return stations.where((s) => s.isFavorite).toList();
      case GasStationFilter.all:
        return stations;
    }
  }

  /// Precio mínimo entre todas las estaciones (para destacar la más barata).
  double get minPrice => stations.isEmpty
      ? 0
      : stations.map((s) => s.price95).reduce((a, b) => a < b ? a : b);
}
