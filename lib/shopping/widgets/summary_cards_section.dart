import 'package:flutter/material.dart';

/// Fila de 4 tarjetas de resumen (compras, gasto, promedio, ahorro).
class SummaryCardsSection extends StatelessWidget {
  const SummaryCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: const [
          _SummaryCard(
            icon: Icons.shopping_bag_outlined,
            iconBg: Color(0xFFD6F5E3),
            iconColor: Color(0xFF2ECC71),
            label: 'Compras este mes',
            value: '12',
            sub: 'Facturas',
          ),
          SizedBox(width: 8),
          _SummaryCard(
            icon: Icons.wallet_outlined,
            iconBg: Color(0xFFDCE8FF),
            iconColor: Color(0xFF3A6FF7),
            label: 'Gasto total',
            value: '342,70 €',
            sub: 'Este mes',
          ),
          SizedBox(width: 8),
          _SummaryCard(
            icon: Icons.bar_chart_rounded,
            iconBg: Color(0xFFEDE0FF),
            iconColor: Color(0xFF7B3FE4),
            label: 'Gasto promedio',
            value: '28,56 €',
            sub: 'Por compra',
          ),
          SizedBox(width: 8),
          _SummaryCard(
            icon: Icons.trending_down_rounded,
            iconBg: Color(0xFFFFEEDD),
            iconColor: Color(0xFFE8813A),
            label: 'Ahorro potencial',
            value: '45,30 €',
            sub: 'Este mes',
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.sub,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: Colors.black54),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              sub,
              style: const TextStyle(fontSize: 10, color: Colors.black45),
            ),
          ],
        ),
      ),
    );
  }
}
