import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // no instance

  // ===== PREMIUM FINTECH BRAND PALETTE =====

  // === PRIMARY BRAND COLORS (YELLOW) ===
  static const Color primaryYellow = Color(0xFFFED702);
  static const Color darkYellow = Color(0xFF6D5B00);
  static const Color lightYellow = Color(0xFFFFE169);
  static const Color accentYellow = Color(0xFFFFF3BC);

  // === BASE COLORS ===
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000100);

  // === DARK THEME SURFACES ===
  static const Color darkGray = Color(0xFF0B0B0A);
  static const Color midGray = Color(0xFF131311);
  static const Color lightGray = Color(0xFF1D1D1A);
  static const Color surface1 = Color(0xFF161613);
  static const Color surface2 = Color(0xFF1B1B17);

  // === TEXT COLORS ===
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFC8C8BF);
  static const Color textMuted = Color(0xFFACA9A1); // rgba(255,255,255,0.68)

  // === OTHER COLORS ===
  static const Color iconMuted = Color(0xFFD8B74F);
  static const Color borderSoft = Color(0x14FFFFFF); // rgba(255,255,255,0.08)

  // === BACKGROUND & GLOWS ===
  static const Color backgroundDark = black;
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [black, Color(0xFF0A0A08), black],
  );

  // Surface gradient for cards and containers (new yellow gradient)
  static const LinearGradient surfaceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryYellow,
      primaryYellow,
      lightYellow,
      primaryYellow,
      primaryYellow,
    ],
  );

  // Radial glows for background
  static const Color topLeftGlow = Color(0x0FFE6D02); // rgba(254,215,2,0.06)
  static const Color bottomRightGlow = Color(
    0x0AFED702,
  ); // rgba(254,215,2,0.04)

  // === CARD & SURFACE THEME ===
  static const Color cardBackground = surface1;
  static const Color cardBorder = borderSoft;
  static const Color inputBackground = surface2;
  static const Color inputBorder = borderSoft;
  static const Color inputBorderFocus = primaryYellow;

  // === LEGACY SUPPORT (mapped to new colors) ===
  static const Color surfaceDark = surface1;
  static const Color primary = primaryYellow;
  static const Color highlight = primaryYellow;
  static const Color mutedText = textMuted;
  static const Color backgroundLight = lightGray;
  static const Color accentDark = surface2;
  static const Color border = borderSoft;

  // === STATUS COLORS ===
  static const Color success = Color(0xFF2ECC71);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = primaryYellow;
  static const Color textDisabled = Color(0xFF6B7280);
}
