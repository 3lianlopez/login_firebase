import 'package:flutter/material.dart';
import 'summary_item.dart';

/// Sección de resumen rápido con 3 métricas clave.
class QuickSummarySection extends StatelessWidget {
  const QuickSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resumen rápido',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: SummaryItem(
                  bgColor: Color(0xFFE8F8EF),
                  icon: Icons.shopping_cart_outlined,
                  iconColor: Color(0xFF2ECC71),
                  label: 'Compras este mes',
                  value: '12',
                  sub: 'Facturas',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: SummaryItem(
                  bgColor: Color(0xFFEEF2FF),
                  icon: Icons.layers_outlined,
                  iconColor: Color(0xFF6366F1),
                  label: 'Categoría mayor gasto',
                  value: 'Alimentación',
                  sub: '180,45 €',
                  valueFontSize: 13,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: SummaryItem(
                  bgColor: Color(0xFFE8F8EF),
                  icon: Icons.savings_outlined,
                  iconColor: Color(0xFF2ECC71),
                  label: 'Ahorro potencial',
                  value: '45,30 €',
                  sub: 'Este mes',
                  valueFontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
