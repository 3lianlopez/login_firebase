import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:login_firebase/shopping/controllers/shopping_controller.dart';
import 'package:login_firebase/shopping/models/shopping_model.dart';

/// Barra horizontal de chips para filtrar por categoría.
/// Lee y actualiza [ShoppingController] vía Provider.
class CategoryTabsSection extends StatelessWidget {
  const CategoryTabsSection({super.key});

  static const _tabs = [
    _TabItem(Category.todas, Icons.label_outline, 'Todas'),
    _TabItem(
      Category.alimentacion,
      Icons.shopping_basket_outlined,
      'Alimentación',
    ),
    _TabItem(
      Category.transporte,
      Icons.local_gas_station_outlined,
      'Transporte',
    ),
    _TabItem(Category.hogar, Icons.home_outlined, 'Hogar'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ShoppingController>();

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          ..._tabs.map(
            (t) => _CategoryChip(
              tab: t,
              isSelected: controller.selectedCategory == t.category,
              onSelected: () => controller.selectCategory(t.category),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz, size: 16),
            label: const Text('Más'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black54,
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Modelos locales ────────────────────────────────────────────────────────────

class _TabItem {
  final Category category;
  final IconData icon;
  final String label;
  const _TabItem(this.category, this.icon, this.label);
}

// ── Chip individual ────────────────────────────────────────────────────────────

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.tab,
    required this.isSelected,
    required this.onSelected,
  });

  final _TabItem tab;
  final bool isSelected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: isSelected
            ? null
            : Icon(tab.icon, size: 16, color: Colors.black54),
        label: Text(tab.label),
        selected: isSelected,
        onSelected: (_) => onSelected(),
        selectedColor: const Color(0xFF2ECC71),
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          fontSize: 13,
        ),
        side: BorderSide(
          color: isSelected ? const Color(0xFF2ECC71) : Colors.grey.shade300,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        showCheckmark: false,
      ),
    );
  }
}
