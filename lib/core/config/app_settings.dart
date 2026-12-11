import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {
  static const _localePreferenceKey = 'app_locale';
  static const _themeModePreferenceKey = 'app_theme_mode';
  static const _supportedLanguageCodes = {'en', 'fr', 'ar'};

  String _fullName = 'Amira mehaj';
  bool _hasCustomFullName = false;
  Uint8List? _profilePhoto;
  ThemeMode _themeMode = ThemeMode.dark;
  Locale _locale = const Locale('en');

  String get fullName => _fullName;
  bool get hasCustomFullName => _hasCustomFullName;
  Uint8List? get profilePhoto => _profilePhoto;
  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  static Future<AppSettings> load() async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString(_localePreferenceKey);
    final themeMode = preferences.getString(_themeModePreferenceKey);
    final settings = AppSettings();
    if (_supportedLanguageCodes.contains(languageCode)) {
      settings._locale = Locale(languageCode!);
    }
    settings._themeMode = switch (themeMode) {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };
    return settings;
  }

  void updateFullName(String value) {
    final name = value.trim();
    if (name.isEmpty || name == _fullName) return;
    _fullName = name;
    _hasCustomFullName = true;
    notifyListeners();
  }

  void updateProfilePhoto(Uint8List? value) {
    _profilePhoto = value;
    notifyListeners();
  }

  Future<void> updateThemeMode(ThemeMode value) async {
    if (value == _themeMode) return;
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _themeModePreferenceKey,
      value.name,
    );
    if (!saved) {
      throw StateError('Could not persist the application theme');
    }
    _themeMode = value;
    notifyListeners();
  }

  Future<void> updateLocale(Locale value) async {
    if (!_supportedLanguageCodes.contains(value.languageCode)) {
      throw ArgumentError.value(
        value,
        'value',
        'Unsupported application locale',
      );
    }
    if (value == _locale) return;
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _localePreferenceKey,
      value.languageCode,
    );
    if (!saved) {
      throw StateError('Could not persist the application language');
    }
    _locale = value;
    notifyListeners();
  }
}

class AppSettingsScope extends InheritedNotifier<AppSettings> {
  const AppSettingsScope({
    super.key,
    required AppSettings settings,
    required super.child,
  }) : super(notifier: settings);

  static AppSettings? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AppSettingsScope>()
        ?.notifier;
  }
}
