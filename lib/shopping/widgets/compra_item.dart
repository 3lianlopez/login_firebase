import 'package:flutter/material.dart';
import 'package:login_firebase/shopping/models/shopping_model.dart';
import 'package:login_firebase/shopping/widgets/store_logo.dart';

/// Tarjeta de una compra individual en el historial.
class CompraItem extends StatelessWidget {
  const CompraItem({super.key, required this.shopping});

  final Shopping shopping;

  @override
  Widget build(BuildContext context) {
    final catColor = _categoryColor(shopping.category);
    final catLabel = _categoryLabel(shopping.category);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          StoreLogo(name: shopping.tienda),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shopping.tienda,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                _CategoryBadge(label: catLabel, color: catColor),
                const SizedBox(height: 4),
                Text(
                  shopping.fecha,
                  style: const TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${shopping.importe.toStringAsFixed(2).replaceAll('.', ',')} €',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              const _ScannedBadge(),
            ],
          ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right, color: Colors.black38, size: 20),
        ],
      ),
    );
  }

  // ── Helpers de categoría ─────────────────────────────────────────────────

  static Color _categoryColor(Category c) => switch (c) {
    Category.alimentacion => const Color(0xFF2ECC71),
    Category.transporte => const Color(0xFF3A6FF7),
    Category.hogar => const Color(0xFF7B3FE4),
    _ => Colors.grey,
  };

  static String _categoryLabel(Category c) => switch (c) {
    Category.alimentacion => 'Alimentación',
    Category.transporte => 'Transporte',
    Category.hogar => 'Hogar',
    _ => 'Todas',
  };
}

// ── Sub-widgets privados ──────────────────────────────────────────────────────

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ScannedBadge extends StatelessWidget {
  const _ScannedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFD6F5E3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Escaneada',
        style: TextStyle(
          fontSize: 11,
          color: Color(0xFF1BAD5A),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
