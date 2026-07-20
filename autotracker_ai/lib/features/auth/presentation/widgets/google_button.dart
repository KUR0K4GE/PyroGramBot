import 'package:flutter/material.dart';

import 'package:autotracker_ai/core/constants/app_strings.dart';
import 'package:autotracker_ai/core/theme/app_colors.dart';

/// Botón "Continuar con Google". El logo se sustituye por el asset oficial
/// (assets/icons/google.png) cuando lo añadamos; por ahora, un icono.
class GoogleButton extends StatelessWidget {
  const GoogleButton({required this.onPressed, super.key});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        side: BorderSide(
          color: isDark ? AppColors.borderDark : AppColors.border,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        foregroundColor: isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimary,
      ),
      icon: const Icon(Icons.g_mobiledata_rounded, size: 28),
      label: const Text(
        AppStrings.continueWithGoogle,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}
