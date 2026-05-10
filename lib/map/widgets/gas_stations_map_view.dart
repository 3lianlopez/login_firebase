import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:login_firebase/map/models/gas_station_model.dart';

/// Vista del mapa usando flutter_map + OpenStreetMap
class GasStationsMapView extends StatefulWidget {
  final List<GasStation> stations;
  final GasStation? cheapest;

  const GasStationsMapView({super.key, required this.stations, this.cheapest});

  @override
  State<GasStationsMapView> createState() => _GasStationsMapViewState();
}

class _GasStationsMapViewState extends State<GasStationsMapView> {
  late final MapController _mapController;

  // Ubicación usuario (ejemplo Madrid)
  static final LatLng _userLocation = LatLng(40.4300, -3.7050);

  double _zoom = 14.5;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  void _zoomIn() {
    _zoom += 1;
    _mapController.move(_mapController.camera.center, _zoom);
  }

  void _zoomOut() {
    _zoom -= 1;
    _mapController.move(_mapController.camera.center, _zoom);
  }

  void _centerOnUser() {
    _mapController.move(_userLocation, _zoom);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(initialCenter: _userLocation, initialZoom: _zoom),

          children: [
            // ───────────────── TILE LAYER ─────────────────
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.login_firebase',
            ),

            // ───────────────── USER MARKER ─────────────────
            MarkerLayer(
              markers: [
                Marker(
                  point: _userLocation,
                  width: 24,
                  height: 24,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.35),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // ───────────────── GAS STATIONS ─────────────────
            MarkerLayer(
              markers: widget.stations.map((station) {
                final isCheapest = station.id == widget.cheapest?.id;

                return Marker(
                  point: LatLng(station.latitude, station.longitude),
                  width: 90,
                  height: 70,
                  alignment: Alignment.topCenter,
                  child: _PriceMarker(station: station, isCheapest: isCheapest),
                );
              }).toList(),
            ),
          ],
        ),

        // ───────────────── FLOATING CONTROLS ─────────────────
        Positioned(
          right: 12,
          top: 12,
          child: Column(
            children: [
              _MapControlButton(icon: Icons.my_location, onTap: _centerOnUser),

              const SizedBox(height: 8),

              _MapControlButton(icon: Icons.add, onTap: _zoomIn),

              const SizedBox(height: 8),

              _MapControlButton(icon: Icons.remove, onTap: _zoomOut),
            ],
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────────────────
/// Widget visual del marcador de precio
/// ─────────────────────────────────────────────────────────
class _PriceMarker extends StatelessWidget {
  final GasStation station;
  final bool isCheapest;

  const _PriceMarker({required this.station, required this.isCheapest});

  @override
  Widget build(BuildContext context) {
    final borderColor = isCheapest ? Colors.green : station.brandColor;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                station.price95.toStringAsFixed(3).replaceAll('.', ','),

                style: TextStyle(
                  color: borderColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const Text(
                '€/l',
                style: TextStyle(color: Colors.grey, fontSize: 10),
              ),
            ],
          ),
        ),

        // Punta marcador
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              left: BorderSide(color: borderColor, width: 2),
              bottom: BorderSide(color: borderColor, width: 2),
            ),
          ),
          transform: Matrix4.rotationZ(0.8),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────────────────
/// Botón flotante del mapa
/// ─────────────────────────────────────────────────────────
class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MapControlButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(icon, size: 20, color: const Color(0xFF333333)),
        ),
      ),
    );
  }
}
