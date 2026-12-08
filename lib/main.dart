import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'admin/admin_app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// TEAMMATE'S HOME SCREEN
import 'screens/home/homePage.dart' hide AppColors;

// MY THEME
import 'core/constants/app_colors.dart';
import 'app/app_settings.dart';

// MY AUTHENTICATION SCREENS
import 'features/auth/login_screen.dart';
import 'features/auth/signup_screen.dart';
import 'features/auth/enterprise_login_screen.dart';
import 'features/auth/enterprise_signup_screen.dart';

// MY OTHER SCREENS
import 'features/community/create_community_screen.dart';
import 'features/items/post_found_item_screen.dart';
import 'features/items/post_lost_item_screen.dart';
import 'screens/communities/browseScreen.dart';
import 'screens/communities/communities_dashboard/community_shell.dart';
import 'profile/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vhvdvitmtuatcqbtskpl.supabase.co',
    publishableKey: 'sb_publishable_rqDG_QOijydJnCxlW0I4ZA_miPf-inB',
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AppSettings _settings = AppSettings();

  @override
  void initState() {
    super.initState();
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
      supportedLocales: const [Locale('en'), Locale('fr'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Light theme used when selected in profile settings.
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFFF7F8),
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: Colors.white,
          onSurface: Color(0xFF280C14),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF7F8),
          foregroundColor: Color(0xFF280C14),
          centerTitle: true,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: AppColors.card,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.text,
          centerTitle: true,
        ),
      ),
      builder: (context, child) =>
          AppSettingsScope(settings: _settings, child: child!),

      // FIRST SCREEN: MY LOGIN SCREEN
      home: const LoginScreen(),

      // APPLICATION ROUTES
      routes: {
        // Authentication
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),

        // Enterprise authentication
        '/enterprise-login': (context) => const EnterpriseLoginScreen(),
        '/enterprise-signup': (context) => const EnterpriseSignupScreen(),

        // TEAMMATE'S REAL HOME SCREEN
        '/normal-home': (context) => const HomePage(),
        '/admin-home': (context) => const FindyAdminApp(),
        '/community-browse': (context) => const CommunityBrowsePage(),
        '/community-dashboard': (context) => const CommunityShell(),

        // My item screens
        '/post-lost-item': (context) => const PostLostItemScreen(),
        '/post-found-item': (context) => const PostFoundItemScreen(),

        // My enterprise screen
        '/create-community': (context) => const CreateCommunityScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
