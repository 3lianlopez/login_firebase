import 'package:flutter/material.dart';

/// Ítem individual del resumen rápido.
class SummaryItem extends StatelessWidget {
  final Color bgColor;
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String sub;
  final double valueFontSize;

  const SummaryItem({
    super.key,
    required this.bgColor,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.sub,
    this.valueFontSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 9, color: Color(0xFF888888)),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: valueFontSize,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1A1A2E),
          ),
        ),
        Text(
          sub,
          style: const TextStyle(fontSize: 9, color: Color(0xFF888888)),
        ),
      ],
    );
  }
}
