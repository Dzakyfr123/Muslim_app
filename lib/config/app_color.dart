import 'package:flutter/material.dart';

class AppColor {
  // Primary
  static const Color primary = Color(0xFF1B5E20);
  static const Color primaryLight = Color(0xFF2E7D32);
  static const Color primaryDark = Color(0xFF0D3B0F);

  // Accent
  static const Color gold = Color(0xFFFFD54F);
  static const Color goldDark = Color(0xFFFFC107);
  static const Color goldDeep = Color(0xFFFF8F00);

  // Background
  static const Color darkBg = Color(0xFF0A1A0C);
  static const Color surface = Color(0xFF142216);
  static const Color surfaceLight = Color(0xFF1C3020);
  static const Color surfaceCard = Color(0xFF1A2E1C);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA5D6A7);
  static const Color textMuted = Color(0xFF6B8E6E);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE57373);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFFFD54F), Color(0xFFFFC107), Color(0xFFFF8F00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [Color(0xFF142216), Color(0xFF1C3020)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
