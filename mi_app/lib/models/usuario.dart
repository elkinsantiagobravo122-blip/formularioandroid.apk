import 'dart:convert';

class Usuario {
  final String uid;
  final String email;
  final String nombre;
  final String pasatiempo;
  final String profesion;
  final DateTime fechaRegistro;

  Usuario({
    required this.uid,
    required this.email,
    required this.nombre,
    required this.pasatiempo,
    required this.profesion,
    required this.fechaRegistro,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'nombre': nombre,
      'pasatiempo': pasatiempo,
      'profesion': profesion,
      'fechaRegistro': fechaRegistro.toIso8601String(),
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      nombre: map['nombre'] ?? '',
      pasatiempo: map['pasatiempo'] ?? '',
      profesion: map['profesion'] ?? '',
      fechaRegistro: DateTime.parse(map['fechaRegistro']),
    );
  }

  String toJson() => json.encode(toMap());

  factory Usuario.fromJson(String source) =>
      Usuario.fromMap(json.decode(source));

  Usuario copyWith({
    String? uid,
    String? email,
    String? nombre,
    String? pasatiempo,
    String? profesion,
    DateTime? fechaRegistro,
  }) {
    return Usuario(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      nombre: nombre ?? this.nombre,
      pasatiempo: pasatiempo ?? this.pasatiempo,
      profesion: profesion ?? this.profesion,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
    );
  }
}
