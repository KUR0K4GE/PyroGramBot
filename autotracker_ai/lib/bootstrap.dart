import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:autotracker_ai/app.dart';
import 'package:autotracker_ai/core/config/firebase_options.dart';
import 'package:autotracker_ai/features/onboarding/onboarding_providers.dart';

/// Inicializa dependencias globales antes de arrancar la UI y monta el
/// árbol de Riverpod con los overrides necesarios.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Prefs síncronas para leer el flag de onboarding en el arranque.
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const AutoTrackerApp(),
    ),
  );
}
