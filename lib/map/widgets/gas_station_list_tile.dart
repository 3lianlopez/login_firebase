import 'package:flutter/material.dart';
import 'package:login_firebase/map/models/gas_station_model.dart';

class GasStationListTile extends StatelessWidget {
  final GasStation station;
  final bool isCheapest;
  final double minPrice;
  final VoidCallback onFavoriteTap;

  const GasStationListTile({
    super.key,
    required this.station,
    required this.isCheapest,
    required this.minPrice,
    required this.onFavoriteTap,
  });

  /// Determina el color del precio según su posición relativa al mínimo.
  Color _priceColor() {
    final diff = station.price95 - minPrice;
    if (diff < 0.001) return const Color(0xFF2E9E44); // más barata → verde
    if (diff < 0.05) return const Color(0xFF1A1A1A);  // normal
    if (diff < 0.09) return const Color(0xFFE67E22);  // cara → naranja
    return const Color(0xFFE53935);                   // muy cara → rojo
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      color: Colors.white,
      child: Row(
        children: [
          // ── Logo ────────────────────────────────────────────────────────
          _BrandLogo(station: station),
          const SizedBox(width: 12),

          // ── Info ─────────────────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  station.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      station.formattedDistance,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF888888),
                      ),
                    ),
                    if (station.isOpen24h) ...[
                      const Text(
                        ' • ',
                        style: TextStyle(color: Color(0xFF888888), fontSize: 12),
                      ),
                      const Text(
                        'Abierta 24h',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2E9E44),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  station.address,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF888888),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // ── Precio + favorito ─────────────────────────────────────────────
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                station.formattedPrice,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _priceColor(),
                ),
              ),
              const Text(
                'Gasolina 95',
                style: TextStyle(fontSize: 11, color: Color(0xFF999999)),
              ),
              const SizedBox(height: 4),
              if (isCheapest)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5EB),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Más barata',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF2E9E44),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),

          // ── Favorito ──────────────────────────────────────────────────────
          GestureDetector(
            onTap: onFavoriteTap,
            child: Icon(
              station.isFavorite ? Icons.favorite : Icons.favorite_border,
              size: 22,
              color: station.isFavorite
                  ? const Color(0xFFE53935)
                  : const Color(0xFFCCCCCC),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  final GasStation station;

  const _BrandLogo({required this.station});

  @override
  Widget build(BuildContext context) {
    if (station.logoUrl != null) {
      return ClipOval(
        child: Image.network(
          station.logoUrl!,
          width: 52,
          height: 52,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallbackAvatar(),
        ),
      );
    }
    return _fallbackAvatar();
  }

  Widget _fallbackAvatar() {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: station.brandColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          station.name[0],
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
