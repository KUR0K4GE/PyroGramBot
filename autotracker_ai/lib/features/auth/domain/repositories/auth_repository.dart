import 'package:autotracker_ai/features/auth/domain/entities/app_user.dart';

/// Contrato de autenticación. La UI y los controllers dependen de esta
/// abstracción, no de Firebase directamente (fácil de testear/mockear).
abstract interface class AuthRepository {
  /// Emite el usuario actual en cada cambio de sesión.
  /// [AppUser.empty] cuando no hay sesión.
  Stream<AppUser> authStateChanges();

  /// Usuario actual (síncrono), o [AppUser.empty].
  AppUser get currentUser;

  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AppUser> registerWithEmail({
    required String name,
    required String email,
    required String password,
  });

  Future<AppUser> signInWithGoogle();

  Future<void> sendPasswordReset(String email);

  Future<void> signOut();
}
