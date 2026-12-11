import 'package:flutter/material.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/core/config/findy_app.dart';
import 'package:hello_ensia/core/config/supabase_config.dart';

export 'package:hello_ensia/core/config/findy_app.dart' show MyApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  final settings = await AppSettings.load();
  runApp(MyApp(settings: settings));
}
