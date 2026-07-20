import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:autotracker_ai/core/router/app_routes.dart';
import 'package:autotracker_ai/features/auth/data/auth_providers.dart';
import 'package:autotracker_ai/features/auth/presentation/screens/login_screen.dart';
import 'package:autotracker_ai/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:autotracker_ai/features/auth/presentation/screens/register_screen.dart';
import 'package:autotracker_ai/features/dashboard/presentation/screens/home_screen.dart';
import 'package:autotracker_ai/features/onboarding/onboarding_providers.dart';

/// Router de la app. Redirige según:
///   1) si el usuario ya vio el onboarding,
///   2) si hay sesión activa.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    // Re-evalúa el redirect cuando cambia la sesión.
    refreshListenable: _AuthRefreshNotifier(ref),
    redirect: (context, state) {
      final seenOnboarding = ref.read(onboardingCompletedProvider);
      final isLoggedIn = ref.read(authStateProvider).valueOrNull?.isNotEmpty
          ?? false;

      final path = state.matchedLocation;
      final onOnboarding = path == AppRoutes.onboarding;
      final onAuthPage =
          path == AppRoutes.login || path == AppRoutes.register;

      // 1) Primer arranque: mostrar onboarding.
      if (!seenOnboarding) {
        return onOnboarding ? null : AppRoutes.onboarding;
      }

      // 2) Sin sesión: forzar a login/registro.
      if (!isLoggedIn) {
        return onAuthPage ? null : AppRoutes.login;
      }

      // 3) Con sesión: no dejar volver a onboarding/auth.
      if (onOnboarding || onAuthPage) return AppRoutes.home;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (_, __) => const HomeScreen(),
      ),
    ],
  );
});

/// Puente entre el StreamProvider de sesión y el refreshListenable de GoRouter.
class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(Ref ref) {
    ref.listen(authStateProvider, (_, __) => notifyListeners());
    ref.listen(onboardingCompletedProvider, (_, __) => notifyListeners());
  }
}
