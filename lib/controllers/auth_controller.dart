import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Estado reactivo
  bool isLoading = false;
  String? errorMessage;
  UserModel? currentUser;

  Future<UserModel?> signInWithGoogle() async {
    try {
      isLoading = true;
      errorMessage = null;

      // 1. Abre el popup de Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        isLoading = false;
        return null; // Usuario canceló
      }

      // 2. Obtiene credenciales
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 3. Inicia sesión en Firebase
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      final User? firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        currentUser = UserModel(
          uid: firebaseUser.uid,
          name: firebaseUser.displayName ?? 'Sin nombre',
          email: firebaseUser.email ?? '',
          photoUrl: firebaseUser.photoURL,
        );
        isLoading = false;
        return currentUser;
      }
    } on FirebaseAuthException catch (e) {
      errorMessage = _handleError(e.code);
      isLoading = false;
    } catch (e) {
      errorMessage = 'Error inesperado. Intenta de nuevo.';
      isLoading = false;
    }
    return null;
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
    currentUser = null;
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
