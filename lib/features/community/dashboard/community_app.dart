import 'package:flutter/material.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/core/theme/app_theme.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'community_shell.dart';

ThemeData _communityDarkTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: FindyColors.primary,
    brightness: Brightness.dark,
  ).copyWith(
    primary: FindyColors.primary,
    onPrimary: Colors.white,
    secondary: FindyColors.accent,
    surface: FindyColors.card,
    onSurface: Colors.white,
    onSurfaceVariant: FindyColors.muted,
    outline: FindyColors.border,
    outlineVariant: FindyColors.border,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: scheme,
    scaffoldBackgroundColor: FindyColors.bg,
    appBarTheme: const AppBarTheme(
      backgroundColor: FindyColors.bg,
      foregroundColor: Colors.white,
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
}

class FindyCommunityApp extends StatelessWidget {
  const FindyCommunityApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.maybeOf(context);

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).findyCommunity,
      debugShowCheckedModeBanner: false,
      locale: settings?.locale,
      themeMode: settings?.themeMode ?? ThemeMode.dark,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light,
      darkTheme: _communityDarkTheme(),
      home: const CommunityShell(),
    );
  }
}
