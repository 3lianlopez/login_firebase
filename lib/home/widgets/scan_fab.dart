import 'package:flutter/material.dart';

/// FloatingActionButton de escaneo centrado en el BottomAppBar.
class ScanFab extends StatelessWidget {
  final VoidCallback onPressed;

  const ScanFab({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: const Color(0xFF2ECC71),
      elevation: 4,
      shape: const CircleBorder(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.add_a_photo_outlined, color: Colors.white, size: 22),
          SizedBox(height: 2),
          Text(
            'ESCANEAR',
            style: TextStyle(
              color: Colors.white,
              fontSize: 7,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
