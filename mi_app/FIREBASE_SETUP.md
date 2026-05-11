# Configuración de Firebase en Flutter

Esta guía te ayudará a conectar Firebase con tu proyecto Flutter "Comunidad Conectada".

## 📋 Requisitos previos

- Cuenta en [Firebase Console](https://console.firebase.google.com/)
- Flutter SDK instalado
- Un proyecto Firebase creado

## 🚀 Pasos de configuración

### 1. Crear un proyecto en Firebase Console

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Haz clic en "Crear un proyecto"
3. Ingresa un nombre (ej: "comunidad-conectada")
4. Completa el proceso de creación

### 2. Habilitar autenticación con email

1. En Firebase Console, ve a **Authentication** → **Sign-in method**
2. Habilita **Email/Password**

### 3. Crear una base de datos Firestore

1. Ve a **Firestore Database**
2. Haz clic en **Crear base de datos**
3. Selecciona **Modo de prueba** (o configura reglas de seguridad)
4. Elige una ubicación cercana a tu región

### 4. Instalar flutterfire CLI

Ejecuta en la terminal:

```bash
dart pub global activate flutterfire_cli
```

### 5. Configurar FlutterFire (Automático)

En el directorio de tu proyecto Flutter, ejecuta:

```bash
flutterfire configure
```

Este comando:
- Detectará tu proyecto Firebase
- Generará automáticamente el archivo `lib/firebase_options.dart`
- Configurará las plataformas (Android, iOS, Web, etc.)

### 6. Obtener dependencias

Ejecuta:

```bash
flutter pub get
```

### 7. Configurar Firestore Rules (opcional pero recomendado)

En Firebase Console → Firestore Database → Reglas:

```rules
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Permite leer todos los documentos
    match /usuarios/{document=**} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.uid;
    }
  }
}
```

## 📁 Estructura de datos en Firestore

Tu colección "usuarios" tendrá documentos con la siguiente estructura:

```json
{
  "uid": "USER_ID",
  "email": "usuario@correo.com",
  "nombre": "Juan Pérez",
  "pasatiempo": "Programar",
  "profesion": "Desarrollador",
  "fechaRegistro": "2026-05-09T10:30:00.000Z"
}
```

## 🔐 Reglas de seguridad importantes

Las reglas de seguridad permiten:
- **Cualquiera**: Leer todos los perfiles
- **Usuarios autenticados**: Crear nuevos perfiles
- **Solo el propietario**: Editar su propio perfil

## 🐛 Solución de problemas

### Error: "firebase_options.dart not found"
Ejecuta nuevamente:
```bash
flutterfire configure
```

### Error: "Firestore not initialized"
Asegúrate de que:
1. Firestore esté habilitado en Firebase Console
2. main.dart tenga la inicialización de Firebase

### Error: "Permission denied"
Verifica las reglas de seguridad en Firestore Console

### Error de autenticación
Confirma que "Email/Password" esté habilitado en Authentication

## 📝 Notas importantes

- El archivo `firebase_options.dart` se genera automáticamente - NO lo edites manualmente
- Tus credenciales de Firebase son públicas en el código (es seguro)
- Las reglas de seguridad de Firestore protegen tus datos

## ✅ Verificación

Después de la configuración:
1. Ejecuta `flutter run`
2. Intenta registrarte con un nuevo usuario
3. Verifica que aparezca en "Registro Global"
4. Abre Firebase Console → Firestore → Colección "usuarios" y ve el nuevo documento

## 🎯 Funcionalidades implementadas

✅ **Autenticación con Firebase Auth**
- Registro con email y contraseña
- Validación de contraseña
- Manejo de errores

✅ **Base de datos con Firestore**
- Guardar perfiles de usuarios
- Obtener usuarios en tiempo real con StreamBuilder
- Ordenamiento por fecha de registro

✅ **Almacenamiento local**
- Backup en SharedPreferences
- Funciona sin conexión de emergencia

## 📞 Contacto y soporte

Para más información:
- [Documentación oficial de Firebase for Flutter](https://firebase.flutter.dev/)
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli)
