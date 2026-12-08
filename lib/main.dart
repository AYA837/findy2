import 'package:flutter/material.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/core/config/findy_app.dart';

export 'package:hello_ensia/core/config/findy_app.dart' show MyApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await AppSettings.load();
  runApp(MyApp(settings: settings));
}
