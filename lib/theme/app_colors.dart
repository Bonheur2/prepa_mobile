import 'package:flutter/material.dart';

/// PREPA brand palette. Placeholder values matching an official blue/gold
/// government scheme — replace with exact hex codes from the real NESA logo
/// file if precision matters for brand compliance.
class AppColors {
  AppColors._();

  static const Color primaryBlue = Color(0xFF0B3D91);
  static const Color primaryBlueDark = Color(0xFF072B66);
  static const Color primaryBlueLight = Color(0xFF4870C4);

  static const Color gold = Color(0xFFFFB800);
  static const Color goldDark = Color(0xFFCC9200);

  static const Color background = Color(0xFFF7F9FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);

  static const Color success = Color(0xFF16A34A);
  static const Color error = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);
}
