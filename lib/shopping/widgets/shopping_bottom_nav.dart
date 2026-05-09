import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:login_firebase/shopping/controllers/shopping_controller.dart';

/// Barra de navegación inferior con 4 tabs + espacio central para el FAB.
class ShoppingBottomNav extends StatelessWidget {
  const ShoppingBottomNav({super.key});

  static const _items = [
    _NavItem(Icons.home_outlined,           'Inicio'),
    _NavItem(Icons.shopping_bag_outlined,   'Compras'),
    _NavItem(null,                          ''),       // espacio FAB
    _NavItem(Icons.location_on_outlined,    'Mapa'),
    _NavItem(Icons.person_outline_rounded,  'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ShoppingController>();

    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (i) {
          if (i == 2) return const SizedBox(width: 56); // hueco del FAB

          final item     = _items[i];
          final selected = controller.selectedNav == i;

          return InkWell(
            onTap: () => controller.selectNav(i),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  item.icon,
                  size: 24,
                  color: selected ? const Color(0xFF2ECC71) : Colors.black45,
                ),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 10,
                    color: selected ? const Color(0xFF2ECC71) : Colors.black45,
                    fontWeight:
                        selected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData? icon;
  final String label;
  const _NavItem(this.icon, this.label);
}
