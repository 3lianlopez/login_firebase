import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:login_firebase/shopping/controllers/shopping_controller.dart';
import 'package:login_firebase/shopping/providers/shopping_provider.dart';
import 'package:login_firebase/shopping/widgets/action_row_section.dart';
import 'package:login_firebase/shopping/widgets/category_tabs_section.dart';
import 'package:login_firebase/shopping/widgets/compra_item.dart';
import 'package:login_firebase/shopping/widgets/historial_header.dart';
import 'package:login_firebase/shopping/widgets/shopping_header.dart';
import 'package:login_firebase/shopping/widgets/summary_cards_section.dart';

/// Punto de entrada de la pantalla.
/// Solo inyecta el Provider y delega la vista a [_ShoppingView].
class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShoppingProvider(child: _ShoppingView());
  }
}

/// Vista pura: construye el Scaffold componiendo los widgets separados.
class _ShoppingView extends StatelessWidget {
  const _ShoppingView();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ShoppingController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: ShoppingHeader()),
                  const SliverToBoxAdapter(child: SummaryCardsSection()),
                  const SliverToBoxAdapter(child: CategoryTabsSection()),
                  const SliverToBoxAdapter(child: HistorialHeader()),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) =>
                          CompraItem(shopping: controller.filtradas[i]),
                      childCount: controller.filtradas.length,
                    ),
                  ),
                  const SliverToBoxAdapter(child: ActionRowSection()),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                ],
              ),
            ),
            //const ShoppingBottomNav(),
          ],
        ),
      ),
      //floatingActionButton: const ScanFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
