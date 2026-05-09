import 'package:flutter/material.dart';

/// Avatar circular con la inicial y el color de la tienda.
class StoreLogo extends StatelessWidget {
  const StoreLogo({super.key, required this.name});

  final String name;

  static const _colors = <String, Color>{
    'Mercadona': Color(0xFF00913F),
    'Carrefour': Color(0xFF004B93),
    'Repsol': Color(0xFFEA1B2E),
    'Amazon': Color(0xFFFF9900),
    'Alcampo': Color(0xFFD7000F),
  };

  @override
  Widget build(BuildContext context) {
    final initial = name.substring(0, 1).toUpperCase();
    final color = _colors[name] ?? Colors.grey;

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        // ignore: deprecated_member_use
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
