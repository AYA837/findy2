import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';

class FindyColors {
  static const bg = Color(0xFF140508);
  static const card = Color(0xFF2B0D13);
  static const border = Color(0xFF4A1A24);
  static const primary = Color(0xFFB71C2E);
  static const accent = Color(0xFFFF6B7D);
  static const muted = Color(0xFFC9A0A7);

  static bool _isLight(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light;

  static Color bgFor(BuildContext context) =>
      _isLight(context) ? AppColors.lightBackground : bg;
  static Color cardFor(BuildContext context) =>
      _isLight(context) ? AppColors.lightSurface : card;
  static Color borderFor(BuildContext context) =>
      _isLight(context) ? AppColors.lightBorder : border;
  static Color primaryFor(BuildContext context) =>
      _isLight(context) ? AppColors.lightPrimaryPlum : primary;
  static Color accentFor(BuildContext context) =>
      _isLight(context) ? AppColors.lightPrimaryRed : accent;
  static Color mutedFor(BuildContext context) =>
      _isLight(context) ? AppColors.lightTextSecondary : muted;
  static Color greenFor(BuildContext context) =>
      _isLight(context) ? const Color(0xFF2E6B4E) : green;
  static Color redFor(BuildContext context) =>
      _isLight(context) ? const Color(0xFF9E2F3F) : red;
  static Color amberFor(BuildContext context) =>
      _isLight(context) ? const Color(0xFF815616) : amber;
  static Color blueFor(BuildContext context) =>
      _isLight(context) ? const Color(0xFF345B8C) : blue;

  // Status colors stay distinct from the theme's structural colors.
  static const green = Color(0xFF4CD08B);
  static const red = Color(0xFFFF5A5F);
  static const amber = Color(0xFFFFB74D);
  static const blue = Color(0xFF6EA8FF);
}
