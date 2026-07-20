import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:autotracker_ai/features/auth/data/auth_providers.dart';
import 'package:autotracker_ai/features/auth/domain/failures/auth_failure.dart';

/// Estado de las operaciones de auth iniciadas por el usuario
/// (login, registro, google). Independiente del estado de sesión (stream).
class AuthController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _run(() => ref.read(authRepositoryProvider).signInWithEmail(
          email: email,
          password: password,
        ));
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await _run(() => ref.read(authRepositoryProvider).registerWithEmail(
          name: name,
          email: email,
          password: password,
        ));
  }

  Future<void> signInWithGoogle() async {
    await _run(() => ref.read(authRepositoryProvider).signInWithGoogle());
  }

  Future<void> signOut() async {
    await _run(() => ref.read(authRepositoryProvider).signOut());
  }

  Future<void> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    try {
      await action();
      state = const AsyncData(null);
    } on AuthFailure catch (failure) {
      // Mensaje vacío = flujo cancelado por el usuario (p. ej. Google).
      if (failure.message.isEmpty) {
        state = const AsyncData(null);
      } else {
        state = AsyncError(failure, StackTrace.current);
      }
    }
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AsyncValue<void>>(AuthController.new);
