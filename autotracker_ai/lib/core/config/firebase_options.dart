// PLANTILLA — NO uses estos valores en producción.
//
// Este archivo lo genera automáticamente FlutterFire CLI. Para conectar tu
// proyecto real de Firebase, ejecuta desde `autotracker_ai/`:
//
//   dart pub global activate flutterfire_cli
//   flutterfire configure
//
// Eso creará tu proyecto en Firebase y sobrescribirá este archivo con las
// claves correctas de cada plataforma. Mientras tanto, estos placeholders
// permiten que el proyecto compile.

import 'package:firebase_core/firebase_core.dart'
    show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'Plataforma no configurada. Ejecuta `flutterfire configure`.',
        );
    }
  }

  // TODO(flutterfire): reemplazar con valores reales vía `flutterfire configure`.
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'PLACEHOLDER_ANDROID_API_KEY',
    appId: 'PLACEHOLDER_ANDROID_APP_ID',
    messagingSenderId: 'PLACEHOLDER_SENDER_ID',
    projectId: 'autotracker-ai',
    storageBucket: 'autotracker-ai.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'PLACEHOLDER_IOS_API_KEY',
    appId: 'PLACEHOLDER_IOS_APP_ID',
    messagingSenderId: 'PLACEHOLDER_SENDER_ID',
    projectId: 'autotracker-ai',
    storageBucket: 'autotracker-ai.appspot.com',
    iosBundleId: 'com.autotracker.ai',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'PLACEHOLDER_WEB_API_KEY',
    appId: 'PLACEHOLDER_WEB_APP_ID',
    messagingSenderId: 'PLACEHOLDER_SENDER_ID',
    projectId: 'autotracker-ai',
    authDomain: 'autotracker-ai.firebaseapp.com',
    storageBucket: 'autotracker-ai.appspot.com',
  );
}
