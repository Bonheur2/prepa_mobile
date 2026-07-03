import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Gold CTA button (e.g. "Start Quiz", "Ask AI Tutor") — visually distinct
/// from the blue primary actions used for navigation/chrome.
class GoldCtaButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const GoldCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      backgroundColor: AppColors.gold,
      foregroundColor: AppColors.textPrimary,
      disabledBackgroundColor: AppColors.border,
      disabledForegroundColor: AppColors.textSecondary,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      overlayColor: AppColors.goldDark.withValues(alpha: 0.2),
    );

    if (icon == null) {
      return ElevatedButton(
        onPressed: onPressed,
        style: style,
        child: Text(label),
      );
    }
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: style,
    );
  }
}
