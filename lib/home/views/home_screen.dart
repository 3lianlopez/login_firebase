import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_firebase/home/providers/home_providers.dart';
import 'package:login_firebase/home/widgets/home_header.dart';
import 'package:login_firebase/home/widgets/summary_cards/summary_cards_row.dart';
import 'package:login_firebase/home/widgets/action_grid/action_grid.dart';
import 'package:login_firebase/home/widgets/quick_summary/quick_summary_section.dart';
import 'package:login_firebase/home/widgets/home_bottom_nav.dart';
import 'package:login_firebase/home/widgets/scan_fab.dart';
import 'package:login_firebase/map/gas_stations_screen.dart';
import 'package:login_firebase/shopping/views/shopping_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeControllerProvider);
    final controller = ref.read(homeControllerProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: _buildPage(homeState.selectedIndex, controller.setSelectedIndex),
      bottomNavigationBar: HomeBottomNav(
        selectedIndex: homeState.selectedIndex,
        onTap: controller.setSelectedIndex,
      ),
      floatingActionButton: ScanFab(onPressed: () {}),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildPage(int selectedIndex, void Function(int) onNavigate) {
    switch (selectedIndex) {
      case 1:
        return const ShoppingScreen();
      case 3:
        return const MapScreen();
      case 4:
        return const Center(child: Text('Perfil próximamente'));
      default:
        return _HomeContent(onNavigate: onNavigate);
    }
  }
}

/// Contenido del tab Home (índice 0).
class _HomeContent extends StatelessWidget {
  final void Function(int) onNavigate;

  const _HomeContent({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const HomeHeader(),
              const SizedBox(height: 20),
              const SummaryCardsRow(),
              const SizedBox(height: 20),
              ActionGrid(onNavigate: onNavigate),
              const SizedBox(height: 20),
              const QuickSummarySection(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
