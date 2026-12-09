import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  SupabaseConfig._();

  static Future<Supabase>? _initialization;

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() {
    final url = const String.fromEnvironment('SUPABASE_URL');
    final anonKey = const String.fromEnvironment('SUPABASE_ANON_KEY');

    if (url.isEmpty || anonKey.isEmpty) {
      throw StateError(
        'SUPABASE_URL and SUPABASE_ANON_KEY must be provided with '
        '--dart-define before starting Findy.',
      );
    }

    return (_initialization ??= Supabase.initialize(
      url: url,
      publishableKey: anonKey,
    )).then((_) {});
  }
}
