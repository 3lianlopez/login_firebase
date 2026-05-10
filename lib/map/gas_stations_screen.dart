import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_firebase/map/models/gas_station_model.dart';
import 'package:login_firebase/map/providers/gas_stations_providers.dart';
import 'package:login_firebase/map/widgets/gas_stations_map_view.dart';

// ─── Colores globales ────────────────────────────────────────────────────────
const _kBlue = Color(0xFF2563EB);
const _kGreen = Color(0xFF16A34A);
const _kOrange = Color(0xFFEA580C);
const _kRed = Color(0xFFDC2626);
const _kGray = Color(0xFF888888);

// ═══════════════════════════════════════════════════════════════════════════════
// MapScreen
// ═══════════════════════════════════════════════════════════════════════════════

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  int _navIndex = 1; // "Mapa" activo
  int _selectorIndex = 0; // 0 = Gasolineras, 1 = Supermercados

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(gasStationsControllerProvider);
    final controller = ref.read(gasStationsControllerProvider.notifier);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),

      // ── Barra de navegación inferior ──────────────────────────────────────
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        selectedItemColor: _kBlue,
        unselectedItemColor: _kGray,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: 'Mapa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),

      body: SafeArea(
        child: Stack(
          children: [
            // ── Mapa (fondo completo) ───────────────────────────────────────
            Positioned.fill(
              child: state.isLoading
                  ? const _MapLoadingPlaceholder()
                  : GasStationsMapView(
                      stations: state.stations,
                      cheapest: state.filteredStations.isNotEmpty
                          ? state.filteredStations.first
                          : null,
                    ),
            ),

            // ── Encabezado flotante ─────────────────────────────────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _FloatingHeader(
                selectorIndex: _selectorIndex,
                onSelectorChanged: (i) => setState(() => _selectorIndex = i),
              ),
            ),

            // ── Controles del mapa (ubicación, zoom) ────────────────────────
            Positioned(
              right: 12,
              bottom: size.height * 0.40 + 20,
              child: const _MapControls(),
            ),

            // ── Panel inferior deslizante ────────────────────────────────────
            DraggableScrollableSheet(
              initialChildSize: 0.40,
              minChildSize: 0.15,
              maxChildSize: 0.85,
              builder: (_, scrollController) => _BottomPanel(
                scrollController: scrollController,
                state: state,
                onFavoriteTap: controller.toggleFavorite,
                onRefresh: controller.refresh,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Encabezado flotante
// ═══════════════════════════════════════════════════════════════════════════════

class _FloatingHeader extends StatelessWidget {
  final int selectorIndex;
  final ValueChanged<int> onSelectorChanged;

  const _FloatingHeader({
    required this.selectorIndex,
    required this.onSelectorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Color(0x18000000), blurRadius: 8)],
      ),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Fila: menú + buscador + campana ────────────────────────────
          Row(
            children: [
              _HeaderIconBtn(icon: Icons.menu, onTap: () {}),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(width: 14),
                      Icon(Icons.search, color: _kGray, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Buscar gasolinera o supermercado',
                          style: TextStyle(color: _kGray, fontSize: 13.5),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _HeaderIconBtn(icon: Icons.notifications_outlined, onTap: () {}),
            ],
          ),

          const SizedBox(height: 12),

          // ── Selector: Gasolineras / Supermercados ───────────────────────
          Row(
            children: [
              _SelectorBtn(
                icon: Icons.local_gas_station,
                label: 'Gasolineras',
                selected: selectorIndex == 0,
                onTap: () => onSelectorChanged(0),
              ),
              const SizedBox(width: 8),
              _SelectorBtn(
                icon: Icons.shopping_cart_outlined,
                label: 'Supermercados',
                selected: selectorIndex == 1,
                onTap: () => onSelectorChanged(1),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Chips de filtro ─────────────────────────────────────────────
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  icon: Icons.tune,
                  label: 'Filtros',
                  hasDropdown: false,
                  onTap: () {},
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  icon: Icons.access_time,
                  label: 'Abiertas ahora',
                  hasDropdown: true,
                  onTap: () {},
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  icon: Icons.swap_vert,
                  label: 'Orden: Precio',
                  hasDropdown: true,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Botón cuadrado de la cabecera (menú / campana) ────────────────────────────

class _HeaderIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderIconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Icon(icon, color: const Color(0xFF374151), size: 22),
      ),
    );
  }
}

// ── Botón del selector principal ──────────────────────────────────────────────

class _SelectorBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SelectorBtn({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? _kBlue : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? _kBlue : const Color(0xFFE5E7EB),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? Colors.white : _kGray, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF374151),
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Chip de filtro ────────────────────────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool hasDropdown;
  final VoidCallback onTap;

  const _FilterChip({
    required this.icon,
    required this.label,
    required this.hasDropdown,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: const Color(0xFF374151)),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(fontSize: 13, color: Color(0xFF374151)),
            ),
            if (hasDropdown) ...[
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down, size: 16, color: _kGray),
            ],
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Controles flotantes del mapa (ubicación + zoom)
// ═══════════════════════════════════════════════════════════════════════════════

class _MapControls extends StatelessWidget {
  const _MapControls();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MapControlBtn(icon: Icons.my_location, onTap: () {}),
        const SizedBox(height: 10),
        _MapControlBtn(icon: Icons.add, onTap: () {}),
        const SizedBox(height: 4),
        _MapControlBtn(icon: Icons.remove, onTap: () {}),
      ],
    );
  }
}

class _MapControlBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MapControlBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Color(0x28000000), blurRadius: 6)],
        ),
        child: Icon(icon, size: 22, color: const Color(0xFF374151)),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Panel inferior deslizante
// ═══════════════════════════════════════════════════════════════════════════════

class _BottomPanel extends StatelessWidget {
  final ScrollController scrollController;
  final GasStationsState state;
  final void Function(String id) onFavoriteTap;
  final Future<void> Function() onRefresh;

  const _BottomPanel({
    required this.scrollController,
    required this.state,
    required this.onFavoriteTap,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final stations = state.filteredStations;
    final minPrice = state.minPrice;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [BoxShadow(color: Color(0x28000000), blurRadius: 12)],
      ),
      child: Column(
        children: [
          // ── Handle ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 6),
            child: Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFCCCCCC),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),

          // ── "N resultados cerca de ti" + Actualizar ──────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 8, 8),
            child: Row(
              children: [
                Text(
                  '${stations.length} resultados cerca de ti',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Color(0xFF111827),
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: onRefresh,
                  icon: const Icon(Icons.refresh, size: 16, color: _kBlue),
                  label: const Text(
                    'Actualizar',
                    style: TextStyle(color: _kBlue, fontSize: 13),
                  ),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: Color(0xFFF0F0F0)),

          // ── Contenido: carga / error / lista ────────────────────────
          Expanded(child: _buildContent(stations, minPrice)),
        ],
      ),
    );
  }

  Widget _buildContent(List<GasStation> stations, double? minPrice) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator(color: _kGreen));
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48, color: Color(0xFFCCCCCC)),
            const SizedBox(height: 12),
            Text(
              state.error!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _kGray),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRefresh,
              style: ElevatedButton.styleFrom(backgroundColor: _kGreen),
              child: const Text(
                'Reintentar',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }

    if (stations.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.local_gas_station,
              size: 48,
              color: Color(0xFFCCCCCC),
            ),
            const SizedBox(height: 12),
            Text(
              state.selectedFilter == GasStationFilter.favorites
                  ? 'No tienes gasolineras favoritas aún.'
                  : 'No se encontraron gasolineras.',
              style: const TextStyle(color: _kGray),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: _kGreen,
      onRefresh: onRefresh,
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: stations.length + 1, // +1 para el botón final
        itemBuilder: (context, i) {
          if (i == stations.length) {
            return const _SeeAllButton();
          }
          final station = stations[i];
          return _StationTile(
            station: station,
            isCheapest: station.price95 == minPrice,
            minPrice: minPrice,
            onFavoriteTap: () => onFavoriteTap(station.id),
          );
        },
      ),
    );
  }
}

// ─── Botón "Ver todas en la lista" ────────────────────────────────────────────

class _SeeAllButton extends StatelessWidget {
  const _SeeAllButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: ElevatedButton(
        onPressed: () {
          // TODO: navegar a la pantalla de lista completa
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _kBlue,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.list_alt, size: 18),
            SizedBox(width: 10),
            Text(
              'Ver todas en la lista',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            SizedBox(width: 10),
            Icon(Icons.arrow_forward, size: 18),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Tile de gasolinera
// ═══════════════════════════════════════════════════════════════════════════════

class _StationTile extends StatelessWidget {
  final GasStation station;
  final bool isCheapest;
  final double? minPrice;
  final VoidCallback onFavoriteTap;

  const _StationTile({
    required this.station,
    required this.isCheapest,
    required this.minPrice,
    required this.onFavoriteTap,
  });

  Color _priceColor(double? price) {
    if (price == null || minPrice == null) return _kGray;
    if (price <= minPrice!) return _kGreen;
    if (price <= minPrice! + 0.05) return _kOrange;
    return _kRed;
  }

  @override
  Widget build(BuildContext context) {
    final price = station.price95; // ⚠️ ADAPTAR al campo de precio de tu modelo

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Logo de la marca ──────────────────────────────────────
              SizedBox(
                width: 60,
                child: Column(
                  children: [
                    if (isCheapest)
                      Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _kGreen,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'MEJOR PRECIO',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 7,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        // ⚠️ ADAPTAR: cambia station.logoUrl por el campo
                        // de tu modelo que tenga la URL del logo.
                        // Si no tienes logos, elimina el Image.network
                        // y deja solo _BrandInitial.
                        child:
                            (station.logoUrl != null &&
                                station.logoUrl!.isNotEmpty)
                            ? Image.network(
                                station.logoUrl!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) =>
                                    _BrandInitial(name: station.name),
                              )
                            : _BrandInitial(name: station.name),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // ── Info: nombre + dirección + horario ────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      station.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      // ⚠️ ADAPTAR: station.address o el campo de dirección
                      station.address ?? '',
                      style: const TextStyle(fontSize: 12.5, color: _kGray),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: _kGreen,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          // ⚠️ ADAPTAR: station.isOpen24h o el campo de horario
                          (station.isOpen24h == true)
                              ? 'Abierta 24h'
                              : 'Abierta',
                          style: const TextStyle(
                            fontSize: 12,
                            color: _kGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ── Precio + distancia + favorito ─────────────────────────
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price != null ? '${price.toStringAsFixed(3)}€' : '—',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _priceColor(price),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // ⚠️ ADAPTAR: si tu modelo tiene un campo `distance`,
                  // descomenta estas líneas:
                  // Text(
                  //   '${station.distance.toStringAsFixed(2)} km',
                  //   style: const TextStyle(fontSize: 12, color: _kGray),
                  // ),
                  // const SizedBox(height: 4),
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Icon(
                      // ⚠️ ADAPTAR: station.isFavorite o el campo de favorito
                      station.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_outline,
                      size: 22,
                      color: station.isFavorite
                          ? const Color(0xFFEF4444)
                          : _kGray,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1, indent: 84, color: Color(0xFFF0F0F0)),
      ],
    );
  }
}

// ── Inicial de la marca (fallback sin logo) ───────────────────────────────────

class _BrandInitial extends StatelessWidget {
  final String name;
  const _BrandInitial({required this.name});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : '?',
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFF374151),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Placeholder mientras carga el mapa
// ═══════════════════════════════════════════════════════════════════════════════

class _MapLoadingPlaceholder extends StatelessWidget {
  const _MapLoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFE8EEE8),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: _kGreen),
            SizedBox(height: 12),
            Text(
              'Cargando mapa...',
              style: TextStyle(color: _kGray, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
