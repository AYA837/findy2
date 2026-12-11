import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:hello_ensia/features/admin/admin_dashboard.dart' as admin;
import 'package:hello_ensia/features/community/dashboard/community_app.dart';
import 'package:hello_ensia/features/profile/profile_screen.dart';
import 'package:hello_ensia/features/profile/profile_model.dart';
import 'package:hello_ensia/features/profile/profile_repository.dart';
import 'package:hello_ensia/features/profile/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('locale changes immediately, persists, and enables Arabic RTL', (
    tester,
  ) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      AppSettingsScope(
        settings: settings,
        child: AnimatedBuilder(
          animation: settings,
          builder: (context, _) => MaterialApp(
            locale: settings.locale,
            themeMode: settings.themeMode,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Builder(
              builder: (context) => Scaffold(
                body: Column(
                  children: [
                    Text(
                      Directionality.of(context).toString(),
                      key: const ValueKey('locale-direction'),
                    ),
                    Text(
                      Theme.of(context).brightness.toString(),
                      key: const ValueKey('theme-brightness'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('TextDirection.ltr'), findsOneWidget);
    expect(find.text('Brightness.dark'), findsOneWidget);
    await settings.updateLocale(const Locale('ar'));
    await settings.updateThemeMode(ThemeMode.light);
    await tester.pumpAndSettle();
    expect(find.text('TextDirection.rtl'), findsOneWidget);
    expect(find.text('Brightness.light'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString('app_locale'),
      'ar',
    );
    final restored = await AppSettings.load();
    expect(restored.locale, const Locale('ar'));
    expect(restored.themeMode, ThemeMode.light);
    restored.dispose();

    await settings.updateLocale(const Locale('fr'));
    await tester.pumpAndSettle();
    expect(find.text('TextDirection.ltr'), findsOneWidget);
  });

  testWidgets('profile opens settings and saves the updated name', (
    tester,
  ) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      AppSettingsScope(
        settings: settings,
        child: AnimatedBuilder(
          animation: settings,
          builder: (context, _) => MaterialApp(
            locale: settings.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: ProfilePage(
              repository: _EmptyProfileRepository(),
              currentUserIdProvider: () => null,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<Locale>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Français').last);
    await tester.pumpAndSettle();
    expect(settings.locale, const Locale('fr'));
    expect(find.text('Langue'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString('app_locale'),
      'fr',
    );

    await tester.drag(find.byType(ListView), const Offset(0, -450));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clair'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.light);
    expect(
      (await SharedPreferences.getInstance()).getString('app_theme_mode'),
      'light',
    );

    await tester.enterText(find.byType(TextField), 'New Profile Name');
    await tester.tap(find.text('Enregistrer le nom'));
    await tester.pumpAndSettle();

    expect(find.text('New Profile Name'), findsOneWidget);
    expect(settings.fullName, 'New Profile Name');
  });

  testWidgets('admin profile opens language and theme settings', (
    tester,
  ) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      AppSettingsScope(
        settings: settings,
        child: MaterialApp(
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const admin.ProfilePage(),
        ),
      ),
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Theme'), findsOneWidget);
    expect(find.text('Full name'), findsNothing);
  });

  testWidgets('community settings open and apply language and theme choices', (
    tester,
  ) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      AppSettingsScope(settings: settings, child: const FindyCommunityApp()),
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('English · Dark'), findsOneWidget);

    await tester.tap(find.text('Language and theme'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<Locale>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Français').last);
    await tester.pumpAndSettle();
    expect(settings.locale, const Locale('fr'));

    await tester.tap(find.text('Clair'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.light);

    final communityApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(communityApp.locale, const Locale('fr'));
    expect(communityApp.themeMode, ThemeMode.light);
  });
}

class _EmptyProfileRepository implements ProfileRepository {
  @override
  Future<ProfileModel?> getProfileById(String userId) async => null;
}
