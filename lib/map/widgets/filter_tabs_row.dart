import 'package:flutter/material.dart';
import 'package:login_firebase/map/models/gas_station_model.dart';

class FilterTabsRow extends StatelessWidget {
  final GasStationFilter selected;
  final ValueChanged<GasStationFilter> onFilterSelected;

  const FilterTabsRow({
    super.key,
    required this.selected,
    required this.onFilterSelected,
  });

  static const _filters = [
    (filter: GasStationFilter.cheapest, icon: Icons.local_offer, label: 'Precio más bajo'),
    (filter: GasStationFilter.nearest, icon: Icons.location_on_outlined, label: 'Más cercanas'),
    (filter: GasStationFilter.openNow, icon: Icons.access_time, label: 'Abiertas ahora'),
    (filter: GasStationFilter.favorites, icon: Icons.star_border, label: 'Favoritas'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final item = _filters[i];
          final isSelected = item.filter == selected;
          return _FilterChip(
            icon: item.icon,
            label: item.label,
            isSelected: isSelected,
            onTap: () => onFilterSelected(item.filter),
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  static const _green = Color(0xFF2E9E44);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5EB) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? _green : const Color(0xFFDDDDDD),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: isSelected ? _green : const Color(0xFF666666),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? _green : const Color(0xFF444444),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
