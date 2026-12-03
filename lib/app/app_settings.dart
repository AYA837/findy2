import 'dart:typed_data';

import 'package:flutter/material.dart';

class AppSettings extends ChangeNotifier {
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

  void updateThemeMode(ThemeMode value) {
    if (value == _themeMode) return;
    _themeMode = value;
    notifyListeners();
  }

  void updateLocale(Locale value) {
    if (value == _locale) return;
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
