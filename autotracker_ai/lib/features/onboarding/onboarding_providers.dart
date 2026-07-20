import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider de SharedPreferences. Se inicializa en bootstrap con override,
/// para que la lectura del flag de onboarding sea síncrona en el arranque.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override en bootstrap con la instancia real.');
});

/// Estado de si el usuario ya vio el onboarding. Persistido localmente.
class OnboardingCompleted extends Notifier<bool> {
  static const String _key = 'onboarding_completed';

  @override
  bool build() {
    return ref.read(sharedPreferencesProvider).getBool(_key) ?? false;
  }

  Future<void> complete() async {
    await ref.read(sharedPreferencesProvider).setBool(_key, true);
    state = true;
  }
}

final onboardingCompletedProvider =
    NotifierProvider<OnboardingCompleted, bool>(OnboardingCompleted.new);
