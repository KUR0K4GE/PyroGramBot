import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:autotracker_ai/features/auth/data/repositories/firebase_auth_repository.dart';
import 'package:autotracker_ai/features/auth/domain/entities/app_user.dart';
import 'package:autotracker_ai/features/auth/domain/repositories/auth_repository.dart';

/// Provider del repositorio de autenticación.
/// Se sobreescribe fácilmente en tests con un fake.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return FirebaseAuthRepository();
});

/// Estado de sesión reactivo. Lo usa el router para redirigir.
final authStateProvider = StreamProvider<AppUser>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});
