import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:login_firebase/shopping/controllers/shopping_controller.dart';
import 'package:login_firebase/shopping/services/shopping_service.dart';

/// Responsabilidad: inyectar el [ShoppingController] en el árbol de widgets.
/// Úsalo envolviendo [ShoppingScreen] o el router que lo navegue.
class ShoppingProvider extends StatelessWidget {
  const ShoppingProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ShoppingController(ShoppingService())..loadCompras(),
      child: child,
    );
  }
}
