import 'package:flutter/material.dart';

class SavingsBanner extends StatelessWidget {
  final double radiusKm;
  final VoidCallback onTapAdvice;

  const SavingsBanner({
    super.key,
    this.radiusKm = 5.0,
    required this.onTapAdvice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FAF2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFB8E0C3)),
      ),
      child: Row(
        children: [
          // ── Icono ─────────────────────────────────────────────────────────
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFD4EDDA),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('🐷', style: TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),

          // ── Texto ─────────────────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '¡Ahorra en cada repostaje!',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A4D2E),
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Text(
                      'Estás viendo las gasolineras más baratas en',
                      style: TextStyle(fontSize: 12, color: Color(0xFF555555)),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E9E44),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${radiusKm.toStringAsFixed(0)} km',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // ── CTA ───────────────────────────────────────────────────────────
          GestureDetector(
            onTap: onTapAdvice,
            child: const Text(
              'Ver consejos',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF2E9E44),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
