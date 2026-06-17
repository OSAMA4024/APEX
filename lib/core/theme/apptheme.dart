import 'package:flutter/material.dart';
import 'appcolors.dart';
import 'app_text_styles.dart';

class ApexTheme {
  // Quick access to theme colors (for backward compatibility)
  static const background = AppColors.backgroundDark;
  static const foreground = AppColors.textPrimary;
  static const card = AppColors.surface1;
  static const border = AppColors.primaryYellow;
  static const primary = AppColors.primaryYellow;
  static const mutedForeground = AppColors.textSecondary;
  static const input = AppColors.surface2;
  static const apexSuccess = AppColors.success;

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    fontFamily: AppTextStyles.fontFamily,

    // Premium Fintech ColorScheme with Yellow & Black
    colorScheme: const ColorScheme.dark(
      // Main colors - Yellow/Gold
      primary: AppColors.primaryYellow,
      onPrimary: AppColors.black,
      primaryContainer: AppColors.darkYellow,
      onPrimaryContainer: AppColors.white,
      // Surfaces - Dark Grays
      background: AppColors.backgroundDark,
      onBackground: AppColors.textPrimary,
      surface: AppColors.surface1,
      onSurface: AppColors.textPrimary,
      surfaceContainerHighest: AppColors.surface1,
      surfaceBright: AppColors.surface1,
      onSurfaceVariant: AppColors.textSecondary,
      // Accents - Yellow highlights
      secondary: AppColors.primaryYellow,
      onSecondary: AppColors.black,
      tertiary: AppColors.lightYellow,
      onTertiary: AppColors.black,
      // Status
      error: AppColors.error,
      onError: AppColors.textPrimary,
      // Borders and outlines
      outline: AppColors.primaryYellow,
      outlineVariant: AppColors.textSecondary,
    ),

    // AppBar theme - Premium black with yellow accents
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundDark,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.primaryYellow),
      titleTextStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),

    // Card theme - Premium surface with subtle borders
    cardTheme: CardThemeData(
      color: AppColors.surface1,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderSoft),
      ),
    ),

    // Input decoration theme - Premium fintech style
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface2,
      hintStyle: const TextStyle(
        color: AppColors.textMuted,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      // Borders
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderSoft),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderSoft),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryYellow, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),

    // Text selection theme - Yellow highlight
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.primaryYellow,
      selectionColor: AppColors.primaryYellow.withOpacity(0.3),
      selectionHandleColor: AppColors.primaryYellow,
    ),

    // Context menu theme (Copy, Paste, Select all)
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryYellow,
        backgroundColor: Colors.transparent,
      ),
    ),

    // Elevated Button theme - Premium yellow buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryYellow,
        foregroundColor: AppColors.black,
        elevation: 4,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        shadowColor: AppColors.primaryYellow.withOpacity(0.3),
      ),
    ),

    // Outlined Button theme - Yellow bordered buttons
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryYellow,
        side: const BorderSide(color: AppColors.primaryYellow, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    // Text Button theme
    textTheme: TextTheme(
      displayLarge: AppTextStyles.displayLarge,
      displayMedium: AppTextStyles.displayMedium,
      displaySmall: AppTextStyles.displaySmall,
      headlineLarge: AppTextStyles.headlineLarge,
      headlineMedium: AppTextStyles.headlineMedium,
      headlineSmall: AppTextStyles.headlineSmall,
      titleLarge: AppTextStyles.titleLarge,
      titleMedium: AppTextStyles.titleMedium,
      titleSmall: AppTextStyles.titleSmall,
      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      bodySmall: AppTextStyles.bodySmall,
      labelLarge: AppTextStyles.labelLarge,
      labelMedium: AppTextStyles.labelMedium,
      labelSmall: AppTextStyles.labelSmall,
    ),

    // Progress Indicator theme - Yellow indicators
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryYellow,
      circularTrackColor: AppColors.surface1,
      linearTrackColor: AppColors.surface1,
    ),

    // Dialog theme - Premium dark surfaces
    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.surface1,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        side: BorderSide(color: AppColors.borderSoft),
      ),
    ),

    // Bottom sheet theme - Premium dark surfaces
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface1,
      modalBackgroundColor: AppColors.backgroundDark,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),

    // Tooltip theme - Yellow accents
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(color: AppColors.borderSoft),
      ),
      textStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),

    // Canvas color for Android selections
    canvasColor: AppColors.surface1,

    // Divider theme - Soft borders
    dividerTheme: DividerThemeData(
      color: AppColors.borderSoft,
      thickness: 1,
      space: 0,
    ),

    // Icon theme - Yellow primary icons
    iconTheme: const IconThemeData(color: AppColors.primaryYellow),

    // Other theme properties
    dividerColor: AppColors.borderSoft,
    disabledColor: AppColors.textMuted,
    hintColor: AppColors.textMuted,
    highlightColor: AppColors.primaryYellow.withOpacity(0.1),
    splashColor: AppColors.primaryYellow.withOpacity(0.2),
  );
}
