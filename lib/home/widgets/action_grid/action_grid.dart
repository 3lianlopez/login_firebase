import 'package:flutter/material.dart';
import 'action_card.dart';

/// Grid 2×2 de acciones principales.
class ActionGrid extends StatelessWidget {
  /// Callback con el índice de la pestaña a la que navegar.
  final void Function(int index) onNavigate;

  const ActionGrid({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ActionCard(
                color: const Color(0xFF2ECC71),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2ECC71), Color(0xFF27AE60)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                icon: Icons.camera_alt_outlined,
                title: 'Escanear factura',
                subtitle: 'Escanea tus tickets y facturas',
                onTap: () {}, // acción del FAB/escáner
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ActionCard(
                color: const Color(0xFF3B82F6),
                gradient: const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                icon: Icons.sell_outlined,
                title: 'Comparar precios',
                subtitle: 'Encuentra los mejores precios y ahorra',
                onTap: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ActionCard(
                color: const Color(0xFF8B5CF6),
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                icon: Icons.shopping_basket_outlined,
                title: 'Mis compras',
                subtitle: 'Historial de compras, filtros y estadísticas',
                onTap: () => onNavigate(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ActionCard(
                color: const Color(0xFFF59E0B),
                gradient: const LinearGradient(
                  colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                icon: Icons.local_gas_station_outlined,
                title: 'Gasolineras',
                subtitle: 'Combustible barato cerca de ti',
                onTap: () => onNavigate(3),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
