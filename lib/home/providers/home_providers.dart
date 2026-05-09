import 'package:login_firebase/home/controllers/home_controller.dart';
import 'package:login_firebase/home/models/home_state.dart';
import 'package:riverpod/legacy.dart';

/// Proveedor del controlador de la pantalla principal.
final homeControllerProvider = StateNotifierProvider<HomeController, HomeState>(
  (ref) => HomeController(),
);
