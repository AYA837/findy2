import 'package:flutter/material.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/core/router/app_routes.dart';
import 'package:hello_ensia/core/theme/app_theme.dart';
import 'package:hello_ensia/features/auth/login_screen.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.settings});

  final AppSettings? settings;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.settings ?? AppSettings();
    _settings.addListener(_onSettingsChanged);
  }

  @override
  void dispose() {
    _settings
      ..removeListener(_onSettingsChanged)
      ..dispose();
    super.dispose();
  }

  void _onSettingsChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Findy',
      debugShowCheckedModeBanner: false,
      themeMode: _settings.themeMode,
      locale: _settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      builder: (context, child) =>
          AppSettingsScope(settings: _settings, child: child!),
      home: const LoginScreen(),
      routes: AppRoutes.routes,
    );
  }
}
