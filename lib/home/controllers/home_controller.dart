import 'package:login_firebase/home/models/home_state.dart';
import 'package:riverpod/legacy.dart';

class HomeController extends StateNotifier<HomeState> {
  HomeController() : super(const HomeState());

  /// Cambia la pestaña activa del BottomNav.
  void setSelectedIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }
}
