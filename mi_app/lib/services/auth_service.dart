import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth;

  AuthService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;

  // Obtener usuario actual
  User? get currentUser => _auth.currentUser;

  // Stream de cambios de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Registrar nuevo usuario con email y contraseña
  Future<UserCredential> registrarUsuario({
    required String email,
    required String contrasena,
  }) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: contrasena,
      );
    } on FirebaseAuthException catch (e) {
      throw _manejarErrorAuth(e);
    }
  }

  /// Iniciar sesión con email y contraseña
  Future<UserCredential> iniciarSesion({
    required String email,
    required String contrasena,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: contrasena,
      );
    } on FirebaseAuthException catch (e) {
      throw _manejarErrorAuth(e);
    }
  }

  /// Cerrar sesión
  Future<void> cerrarSesion() async {
    await _auth.signOut();
  }

  /// Manejo de errores de Firebase Auth
  String _manejarErrorAuth(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'La contraseña es muy débil. Usa al menos 6 caracteres.';
      case 'email-already-in-use':
        return 'Este correo ya está registrado.';
      case 'invalid-email':
        return 'El correo electrónico no es válido.';
      case 'user-not-found':
        return 'Usuario no encontrado.';
      case 'wrong-password':
        return 'Contraseña incorrecta.';
      case 'user-disabled':
        return 'Esta cuenta ha sido deshabilitada.';
      case 'too-many-requests':
        return 'Demasiados intentos fallidos. Intenta más tarde.';
      default:
        return 'Error de autenticación: ${e.message}';
    }
  }
}
