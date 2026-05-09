import 'package:login_firebase/security/login/models/user_state.dart';
import 'package:riverpod/legacy.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends StateNotifier<AuthState> {
  final AuthService authService;

  AuthController(this.authService) : super(const AuthState());

  String? errorMessage;

  UserModel? currentUser;

  Future<UserModel?> signInWithGoogle() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      errorMessage = null;

      final user = await authService.signInWithGoogle();

      currentUser = user;

      return user;
    } on FirebaseAuthException catch (e) {
      errorMessage = _handleError(e.code);
      state = state.copyWith(errorMessage: errorMessage);
    } catch (e) {
      errorMessage = 'Error inesperado. Intenta de nuevo.';
      state = state.copyWith(errorMessage: errorMessage);
    } finally {
      state = state.copyWith(isLoading: false, user: currentUser);
    }

    return null;
  }

  Future<void> signOut() async {
    await authService.signOut();

    currentUser = null;

    state = const AuthState();
  }

  String _handleError(String code) {
    switch (code) {
      case 'account-exists-with-different-credential':
        return 'Esta cuenta ya existe con otro método.';

      case 'network-request-failed':
        return 'Sin conexión a internet.';

      default:
        return 'Error al iniciar sesión.';
    }
  }
}
