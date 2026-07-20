import 'package:autotracker_ai/core/constants/app_strings.dart';

/// Fallo de dominio para autenticación. Trae un mensaje ya localizado
/// (español) listo para mostrar en la UI, sin filtrar detalles de Firebase.
class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  factory AuthFailure.fromCode(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return const AuthFailure(AppStrings.errInvalidCredentials);
      case 'email-already-in-use':
        return const AuthFailure(AppStrings.errEmailInUse);
      case 'network-request-failed':
        return const AuthFailure(AppStrings.errNetwork);
      default:
        return const AuthFailure(AppStrings.errGeneric);
    }
  }

  @override
  String toString() => message;
}
