import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_firebase/security/login/providers/auth_provider.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;

    return Row(
      children: [
        Icon(Icons.menu, color: Colors.grey.shade700, size: 26),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¡Hola, ${user?.name ?? "usuario"}!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              Row(
                children: const [
                  Text(
                    'Gestiona tus gastos y ahorra más ',
                    style: TextStyle(fontSize: 13, color: Color(0xFF888888)),
                  ),
                  Text('💪', style: TextStyle(fontSize: 13)),
                ],
              ),
            ],
          ),
        ),
        _NotificationBell(),
      ],
    );
  }
}

/// Icono de notificaciones con badge.
class _NotificationBell extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          child: Icon(
            Icons.notifications_outlined,
            color: Colors.grey.shade700,
            size: 26,
          ),
        ),
        Positioned(
          right: 4,
          top: 4,
          child: Container(
            width: 18,
            height: 18,
            decoration: const BoxDecoration(
              color: Color(0xFFE53935),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '2',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
