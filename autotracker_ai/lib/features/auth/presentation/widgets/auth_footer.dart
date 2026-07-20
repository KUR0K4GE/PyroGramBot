import 'package:flutter/material.dart';

import 'package:autotracker_ai/core/theme/app_colors.dart';

/// Pie de formularios de auth: "¿No tienes cuenta? Regístrate".
class AuthFooter extends StatelessWidget {
  const AuthFooter({
    required this.leading,
    required this.action,
    required this.onTap,
    super.key,
  });

  final String leading;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          leading,
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
