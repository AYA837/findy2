import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/core/config/supabase_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const _supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'temporary Supabase connectivity check for item_categories',
    () async {
      SharedPreferences.setMockInitialValues({});
      await SupabaseConfig.initialize();

      final categories = await SupabaseConfig.client
          .from('item_categories')
          .select();
      debugPrint('item_categories query result: $categories');
      expect(categories, isA<List<dynamic>>());
    },
    skip: _supabaseUrl.isEmpty || _supabaseAnonKey.isEmpty
        ? 'Pass Supabase URL and publishable key with --dart-define.'
        : false,
  );
}
