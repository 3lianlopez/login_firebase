import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../widgets/google_button.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView>
    with SingleTickerProviderStateMixin {
  late AnimationController _bgController;

  late Animation<Alignment> _topAlignment;

  late Animation<Alignment> _bottomAlignment;

  @override
  void initState() {
    super.initState();

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _topAlignment = TweenSequence<Alignment>([
      TweenSequenceItem(
        tween: Tween(begin: Alignment.topLeft, end: Alignment.topRight),
        weight: 1,
      ),
    ]).animate(_bgController);

    _bottomAlignment = TweenSequence<Alignment>([
      TweenSequenceItem(
        tween: Tween(begin: Alignment.bottomRight, end: Alignment.bottomLeft),
        weight: 1,
      ),
    ]).animate(_bgController);
  }

  @override
  void dispose() {
    _bgController.dispose();

    super.dispose();
  }

  Future<void> _handleLogin() async {
    final controller = ref.read(authControllerProvider.notifier);

    final user = await controller.signInWithGoogle();

    if (user != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('¡Bienvenido, ${user.name}! 🎉'),
          backgroundColor: const Color(0xFF34A853),
        ),
      );

      Navigator.pushReplacementNamed(context, 'home');
    } else if (controller.errorMessage != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(controller.errorMessage!),
          backgroundColor: const Color(0xFFEA4335),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authControllerProvider);

    final controller = ref.read(authControllerProvider.notifier);

    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgController,

        builder: (context, _) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: _topAlignment.value,

                end: _bottomAlignment.value,

                colors: const [
                  Color(0xFF000000),
                  Color(0xFF0a0a1a),
                  Color(0xFF000d1a),
                  Color(0xFF000000),
                ],
              ),
            ),

            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Icon(
                      Icons.lock_rounded,
                      size: 80,
                      color: Color(0xFF4285F4),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Bienvenido',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Inicia sesión para continuar a tu cuenta',
                      style: TextStyle(color: Colors.white54, fontSize: 16),
                    ),

                    const SizedBox(height: 60),

                    GoogleSignInButton(
                      onPressed: _handleLogin,
                      isLoading: isLoading.isLoading,
                    ),

                    const SizedBox(height: 40),

                    const Text(
                      'Al continuar, aceptas nuestros Términos de Servicio y Política de Privacidad',
                      style: TextStyle(color: Colors.white54, fontSize: 16),
                    ),

                    if (controller.errorMessage != null) ...[
                      const SizedBox(height: 16),

                      Text(
                        controller.errorMessage!,
                        style: const TextStyle(
                          color: Color(0xFFEA4335),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
