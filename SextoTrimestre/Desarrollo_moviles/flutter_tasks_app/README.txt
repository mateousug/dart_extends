Flutter Tasks App
=================

Estructura:
- lib/main.dart
- lib/pages/* (login, register, dashboard, home, tasks, task detail)
- lib/models/task_model.dart
- assets/avatar.png
- pubspec.yaml

Instrucciones:
1. Copia la carpeta al directorio donde trabajas con Flutter.
2. Ejecuta `flutter pub get`.
3. Corre en un emulador o dispositivo:
   - Android: `flutter run`
   - iOS: `flutter run` (requiere macOS)
Notas:
- image_picker y shared_preferences requieren configuración adicional en Android/iOS si quieres compilar en dispositivos reales:
  - Android: agrega permisos en AndroidManifest.xml para leer almacenamiento/cámara según necesites.
  - iOS: agrega descripciones de uso en Info.plist.

Este proyecto es una versión completa y modular de la guía que compartiste.