import 'package:flutter/material.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'community_home.dart';

import 'community_shell.dart';

class FindyCommunityApp extends StatelessWidget {
  const FindyCommunityApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.maybeOf(context);
    final scheme =
        ColorScheme.fromSeed(
          seedColor: FindyColors.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: FindyColors.primary,
          onPrimary: Colors.white,
          secondary: FindyColors.accent,
          surface: FindyColors.bg,
        );

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).findyCommunity,
      debugShowCheckedModeBanner: false,
      locale: settings?.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: ThemeData(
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
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const CommunityShell(),
    );
  }
}
