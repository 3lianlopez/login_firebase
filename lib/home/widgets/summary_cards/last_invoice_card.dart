import 'package:flutter/material.dart';
import 'card_shared.dart';

class LastInvoiceCard extends StatelessWidget {
  const LastInvoiceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CardHeader(
            label: 'Última factura',
            iconBg: Color(0xFFF5F5F5),
            icon: Icons.receipt_long_outlined,
            iconColor: Color(0xFF888888),
          ),
          const SizedBox(height: 6),
          const Text(
            'Mercadona',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            '56,23 €',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            '12 May 2024',
            style: TextStyle(fontSize: 9, color: Color(0xFF888888)),
          ),
        ],
      ),
    );
  }
}
