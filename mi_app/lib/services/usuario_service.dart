import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/usuario.dart';

class UsuarioService {
  static const String _key = 'usuarios_registrados';
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _collection = 'usuarios';

  /// Guarda un nuevo usuario en Firestore
  static Future<void> agregarUsuario(Usuario usuario) async {
    try {
      // Guardar en Firestore
      await _db.collection(_collection).doc(usuario.uid).set(usuario.toMap());

      // Guardar también en local (backup)
      await _guardarLocalUsuario(usuario);
    } catch (e) {
      throw Exception('Error al guardar usuario: $e');
    }
  }

  /// Obtiene todos los usuarios desde Firestore
  static Future<List<Usuario>> obtenerUsuarios() async {
    try {
      final QuerySnapshot snapshot = await _db
          .collection(_collection)
          .orderBy('fechaRegistro', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => Usuario.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Si falla Firestore, intenta obtener del almacenamiento local
      return _obtenerUsuariosLocal();
    }
  }

  /// Obtiene un usuario específico por UID
  static Future<Usuario?> obtenerUsuarioPorUid(String uid) async {
    try {
      final DocumentSnapshot doc = await _db
          .collection(_collection)
          .doc(uid)
          .get();

      if (doc.exists) {
        return Usuario.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Error al obtener usuario: $e');
    }
  }

  /// Stream en tiempo real de todos los usuarios
  static Stream<List<Usuario>> obtenerUsuariosStream() {
    return _db
        .collection(_collection)
        .orderBy('fechaRegistro', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Usuario.fromMap(doc.data() as Map<String, dynamic>))
              .toList(),
        );
  }

  /// Actualiza información de un usuario
  static Future<void> actualizarUsuario(Usuario usuario) async {
    try {
      await _db
          .collection(_collection)
          .doc(usuario.uid)
          .update(usuario.toMap());
    } catch (e) {
      throw Exception('Error al actualizar usuario: $e');
    }
  }

  /// Elimina un usuario
  static Future<void> eliminarUsuario(String uid) async {
    try {
      await _db.collection(_collection).doc(uid).delete();
    } catch (e) {
      throw Exception('Error al eliminar usuario: $e');
    }
  }

  /// === Métodos locales (backup) ===

  /// Guarda usuario en SharedPreferences como backup
  static Future<void> _guardarLocalUsuario(Usuario usuario) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> jsonList = prefs.getStringList(_key) ?? [];

      // Eliminar si ya existe (para actualizar)
      jsonList.removeWhere((json) => json.contains(usuario.uid));

      jsonList.add(usuario.toJson());
      await prefs.setStringList(_key, jsonList);
    } catch (e) {
      // Ignorar errores en almacenamiento local
      // Error silencioso - el almacenamiento local es solo un respaldo
    }
  }

  /// Obtiene usuarios del almacenamiento local
  static Future<List<Usuario>> _obtenerUsuariosLocal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String> jsonList = prefs.getStringList(_key) ?? [];
      return jsonList.map((json) => Usuario.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  /// Elimina todos los usuarios (útil para pruebas)
  static Future<void> limpiarUsuarios() async {
    try {
      // Limpiar Firestore
      final QuerySnapshot snapshot = await _db.collection(_collection).get();
      for (var doc in snapshot.docs) {
        await _db.collection(_collection).doc(doc.id).delete();
      }

      // Limpiar local
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (e) {
      throw Exception('Error al limpiar usuarios: $e');
    }
  }
}
