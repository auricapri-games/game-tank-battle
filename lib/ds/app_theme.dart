import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData buildTheme() {
    final base = ThemeData(useMaterial3: true);
    final scheme = const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: Colors.black,
      secondary: AppColors.secondary,
      onSecondary: AppColors.text,
      tertiary: AppColors.accent,
      onTertiary: Colors.black,
      surface: AppColors.background,
      onSurface: AppColors.text,
      surfaceContainerHigh: AppColors.backgroundAlt,
      surfaceContainerHighest: Color(0xFF3A2750),
      outline: Color(0xFF5A3F70),
      outlineVariant: Color(0xFF402954),
      onSurfaceVariant: Color(0xFFE2C699),
      error: Color(0xFFFF4D4D),
      onError: Colors.white,
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: GoogleFonts.pressStart2pTextTheme(base.textTheme).apply(
        bodyColor: AppColors.text,
        displayColor: AppColors.text,
      ),
    );
  }
}
