import 'package:flutter/material.dart';

/// Fila de 3 acciones rápidas: Estadísticas, Exportar, Filtros.
class ActionRowSection extends StatelessWidget {
  const ActionRowSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: const [
          _ActionCard(
            icon: Icons.pie_chart_outline_rounded,
            iconBg: Color(0xFFD6F5E3),
            iconColor: Color(0xFF2ECC71),
            title: 'Estadísticas',
            sub: 'Ver análisis',
          ),
          SizedBox(width: 10),
          _ActionCard(
            icon: Icons.download_rounded,
            iconBg: Color(0xFFDCE8FF),
            iconColor: Color(0xFF3A6FF7),
            title: 'Exportar',
            sub: 'Descargar datos',
          ),
          SizedBox(width: 10),
          _ActionCard(
            icon: Icons.tune_rounded,
            iconBg: Color(0xFFFFF0D6),
            iconColor: Color(0xFFE8813A),
            title: 'Filtros',
            sub: 'Personalizar vista',
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.sub,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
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
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                sub,
                style: const TextStyle(fontSize: 10, color: Colors.black45),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
