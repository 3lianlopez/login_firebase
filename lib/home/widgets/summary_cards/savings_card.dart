import 'package:flutter/material.dart';
import 'card_shared.dart';

class SavingsCard extends StatelessWidget {
  const SavingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CardHeader(
            label: 'Has ahorrado este mes',
            iconBg: Color(0xFFE8F8EF),
            icon: Icons.trending_up,
            iconColor: Color(0xFF2ECC71),
          ),
          const SizedBox(height: 6),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: Color(0xFF2ECC71)),
              children: [
                TextSpan(
                  text: '128,45',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: ' €',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: const [
              Icon(Icons.arrow_upward, color: Color(0xFF2ECC71), size: 12),
              SizedBox(width: 2),
              Text(
                '18% vs. mes anterior',
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF2ECC71),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
