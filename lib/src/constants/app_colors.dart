import 'package:flutter/material.dart';

abstract final class AppColors {
  AppColors._();

  // =========================
  // Brand Colors
  // =========================

  static const Color primaryGreen = Color(0xFF69BE45);
  static const Color primaryGreenLight = Color(0xFF7AC94F);
  static const Color primaryGreenDark = Color(0xFF58A83A);

  // =========================
  // Corporate Blue Colors
  // =========================

  static const Color darkBlue = Color(0xFF102738);
  static const Color darkerBlue = Color(0xFF07141D);
  static const Color deepestBlue = Color(0xFF020A0F);

  // =========================
  // Background Gradient
  // =========================

  static const Color backgroundBlueStart = Color(0xFF17384B);
  static const Color backgroundBlueMiddle = Color(0xFF0C2635);
  static const Color backgroundBlueEnd = Color(0xFF06131C);

  // =========================
  // Overlay Colors
  // =========================

  static const Color overlayTop = Color(0xFF04111A);
  static const Color overlayUpperMiddle = Color(0xFF071B28);
  static const Color overlayLowerMiddle = Color(0xFF071620);
  static const Color overlayBottom = Color(0xFF020A0F);

  // =========================
  // Form Colors
  // =========================

  static const Color fieldBackground = Color(0xFFF4F7F9);
  static const Color fieldBorder = Color(0xFFE4E9ED);
  static const Color fieldHint = Color(0xFF98A3AB);

  // =========================
  // Text Colors
  // =========================

  static const Color bodyText = Color(0xFF5E6B75);
  static const Color secondaryText = Color(0xFF66727C);
  static const Color lightText = Color(0xFFD5DEE4);
  static const Color lighterText = Color(0xFFD8E0E5);

  // =========================
  // Neutral Colors
  // =========================

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;

  static const Color grey400 = Color(0xFFB7C0C7);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);

  // =========================
  // Status Colors
  // =========================

  static const Color success = primaryGreen;
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFF9A825);
  static const Color info = Color(0xFF1976D2);

  // =========================
  // Reusable Opacity Colors
  // =========================

  static Color whiteWithOpacity(double opacity) {
    return white.withOpacity(opacity);
  }

  static Color blackWithOpacity(double opacity) {
    return black.withOpacity(opacity);
  }

  static Color greenWithOpacity(double opacity) {
    return primaryGreen.withOpacity(opacity);
  }
}