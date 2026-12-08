import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';

abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFFFF7F8),
    colorScheme: const ColorScheme.light(
      primary: AppColors.authPrimary,
      secondary: AppColors.authAccent,
      surface: Colors.white,
      onSurface: Color(0xFF280C14),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFF7F8),
      foregroundColor: Color(0xFF280C14),
      centerTitle: true,
    ),
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.authBackground,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.authPrimary,
      secondary: AppColors.authAccent,
      surface: AppColors.authCard,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.authBackground,
      foregroundColor: AppColors.authText,
      centerTitle: true,
    ),
  );
}
