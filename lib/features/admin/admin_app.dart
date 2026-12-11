import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';

import 'admin_shell.dart';

class FindyAdminApp extends StatelessWidget {
  const FindyAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    final parent = Theme.of(context);
    final isDark = parent.brightness == Brightness.dark;
    final scheme = isDark
        ? ColorScheme.fromSeed(
            seedColor: FindyColors.primary,
            brightness: Brightness.dark,
          ).copyWith(
            primary: FindyColors.primary,
            onPrimary: Colors.white,
            secondary: FindyColors.accent,
            surface: FindyColors.bg,
          )
        : parent.colorScheme.copyWith(
            primary: AppColors.lightPrimaryPlum,
            onPrimary: Colors.white,
            secondary: AppColors.lightPrimaryRed,
            surface: AppColors.lightSurface,
            onSurface: AppColors.lightTextPrimary,
            onSurfaceVariant: AppColors.lightTextSecondary,
            outline: AppColors.lightBorder,
            outlineVariant: AppColors.lightBorder,
          );
    final background =
        isDark ? FindyColors.bg : AppColors.lightBackground;
    final surface = isDark ? FindyColors.bg : AppColors.lightSurface;
    final primary = isDark ? FindyColors.primary : AppColors.lightPrimaryPlum;

    final lightTheme = parent.copyWith(
        colorScheme: scheme,
        scaffoldBackgroundColor: background,
        appBarTheme: AppBarTheme(
          backgroundColor: background,
          foregroundColor: scheme.onSurface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        navigationRailTheme: isDark
            ? const NavigationRailThemeData(
                backgroundColor: FindyColors.bg,
                indicatorColor: FindyColors.primary,
              )
            : NavigationRailThemeData(
                backgroundColor: surface,
                indicatorColor: primary,
                selectedIconTheme: IconThemeData(color: scheme.onPrimary),
                unselectedIconTheme: IconThemeData(color: scheme.primary),
                selectedLabelTextStyle: TextStyle(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelTextStyle: TextStyle(
                  color: scheme.onSurfaceVariant,
                ),
              ),
        navigationDrawerTheme: isDark
            ? const NavigationDrawerThemeData(
                backgroundColor: FindyColors.bg,
                indicatorColor: FindyColors.primary,
              )
            : NavigationDrawerThemeData(
                backgroundColor: surface,
                indicatorColor: primary,
              ),
      );
    final darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: FindyColors.bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: FindyColors.bg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: FindyColors.bg,
        indicatorColor: FindyColors.primary,
      ),
      navigationDrawerTheme: const NavigationDrawerThemeData(
        backgroundColor: FindyColors.bg,
        indicatorColor: FindyColors.primary,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );

    return Theme(
      data: isDark ? darkTheme : lightTheme,
      child: const AdminShell(),
    );
  }
}
