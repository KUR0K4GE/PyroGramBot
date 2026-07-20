/// Textos de la UI (español). Centralizados para migrar fácil a i18n (l10n)
/// cuando lo necesitemos. Por ahora, un único punto de verdad.
abstract final class AppStrings {
  static const String appName = 'AutoTracker AI';

  // Onboarding
  static const String onbTitle1 = 'Registra tus viajes solo';
  static const String onbBody1 =
      'AutoTracker detecta tus trayectos en segundo plano por GPS o Bluetooth '
      'y suma tus millas automáticamente.';

  static const String onbTitle2 = 'Escanea tu manual con IA';
  static const String onbBody2 =
      'Fotografía el manual de mantenimiento y la IA crea tus alertas de '
      'servicio automáticamente.';

  static const String onbTitle3 = 'Nunca olvides un servicio';
  static const String onbBody3 =
      'Recibe recordatorios de mantenimiento en el momento justo, según tus '
      'millas reales.';

  static const String onbSkip = 'Saltar';
  static const String onbNext = 'Siguiente';
  static const String onbStart = 'Empezar';

  // Auth compartido
  static const String email = 'Correo electrónico';
  static const String password = 'Contraseña';
  static const String confirmPassword = 'Confirmar contraseña';
  static const String fullName = 'Nombre completo';
  static const String continueWithGoogle = 'Continuar con Google';
  static const String orDivider = 'o';

  // Login
  static const String loginTitle = 'Bienvenido de nuevo';
  static const String loginSubtitle = 'Inicia sesión para continuar';
  static const String loginCta = 'Iniciar sesión';
  static const String forgotPassword = '¿Olvidaste tu contraseña?';
  static const String noAccount = '¿No tienes cuenta? ';
  static const String signUpLink = 'Regístrate';

  // Registro
  static const String registerTitle = 'Crea tu cuenta';
  static const String registerSubtitle = 'Empieza a registrar tus viajes hoy';
  static const String registerCta = 'Crear cuenta';
  static const String haveAccount = '¿Ya tienes cuenta? ';
  static const String signInLink = 'Inicia sesión';

  // Validaciones
  static const String vRequired = 'Este campo es obligatorio';
  static const String vInvalidEmail = 'Introduce un correo válido';
  static const String vShortPassword = 'Mínimo 6 caracteres';
  static const String vPasswordMismatch = 'Las contraseñas no coinciden';

  // Errores auth (genéricos, el mapeo real se hace en el repositorio)
  static const String errGeneric = 'Algo salió mal. Inténtalo de nuevo.';
  static const String errInvalidCredentials = 'Correo o contraseña incorrectos';
  static const String errEmailInUse = 'Este correo ya está registrado';
  static const String errNetwork = 'Sin conexión. Revisa tu internet.';
}
