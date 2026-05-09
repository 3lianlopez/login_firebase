import 'package:flutter/material.dart';

/// BottomNavigationBar de la pantalla principal.
class HomeBottomNav extends StatelessWidget {
  final int selectedIndex;
  final void Function(int) onTap;

  const HomeBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      elevation: 12,
      notchMargin: 8,
      shape: const CircularNotchedRectangle(),
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              index: 0,
              selectedIndex: selectedIndex,
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              label: 'Inicio',
              onTap: onTap,
            ),
            _NavItem(
              index: 1,
              selectedIndex: selectedIndex,
              icon: Icons.shopping_bag_outlined,
              activeIcon: Icons.shopping_bag,
              label: 'Compras',
              onTap: onTap,
            ),
            const SizedBox(width: 56), // hueco del FAB
            _NavItem(
              index: 3,
              selectedIndex: selectedIndex,
              icon: Icons.location_on_outlined,
              activeIcon: Icons.location_on,
              label: 'Mapa',
              onTap: onTap,
            ),
            _NavItem(
              index: 4,
              selectedIndex: selectedIndex,
              icon: Icons.person_outline,
              activeIcon: Icons.person,
              label: 'Perfil',
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final void Function(int) onTap;

  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSelected ? activeIcon : icon,
            color: isSelected
                ? const Color(0xFF2ECC71)
                : const Color(0xFF9CA3AF),
            size: 22,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected
                  ? const Color(0xFF2ECC71)
                  : const Color(0xFF9CA3AF),
              fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
