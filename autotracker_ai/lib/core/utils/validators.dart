import 'package:autotracker_ai/core/constants/app_strings.dart';

/// Validadores reutilizables para formularios.
abstract final class Validators {
  static final RegExp _emailRegex =
      RegExp(r'^[\w.\-+]+@([\w\-]+\.)+[\w\-]{2,}$');

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.vRequired;
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.vRequired;
    if (!_emailRegex.hasMatch(value.trim())) return AppStrings.vInvalidEmail;
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return AppStrings.vRequired;
    if (value.length < 6) return AppStrings.vShortPassword;
    return null;
  }

  static String? Function(String?) confirmPassword(String Function() original) {
    return (String? value) {
      if (value == null || value.isEmpty) return AppStrings.vRequired;
      if (value != original()) return AppStrings.vPasswordMismatch;
      return null;
    };
  }
}
