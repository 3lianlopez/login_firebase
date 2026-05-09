import 'package:flutter/material.dart';
import 'card_shared.dart';

class MonthlyExpenseCard extends StatelessWidget {
  const MonthlyExpenseCard({super.key});

  static const double _spent = 342.70;
  static const double _budget = 500.0;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CardHeader(
            label: 'Gasto mensual',
            iconBg: Color(0xFFE8F0FF),
            icon: Icons.account_balance_wallet_outlined,
            iconColor: Color(0xFF3B82F6),
          ),
          const SizedBox(height: 6),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: Color(0xFF1A1A2E)),
              children: [
                TextSpan(
                  text: '342',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: ',70 €',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Presupuesto: 500 €',
            style: TextStyle(fontSize: 9, color: Color(0xFF888888)),
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _spent / _budget,
              minHeight: 5,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF3B82F6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
