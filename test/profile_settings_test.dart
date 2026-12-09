import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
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
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Builder(
              builder: (context) => Scaffold(
                body: Text(
                  Directionality.of(context).toString(),
                  key: const ValueKey('locale-direction'),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('TextDirection.ltr'), findsOneWidget);
    await settings.updateLocale(const Locale('ar'));
    await tester.pumpAndSettle();
    expect(find.text('TextDirection.rtl'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString('app_locale'),
      'ar',
    );
    final restored = await AppSettings.load();
    expect(restored.locale, const Locale('ar'));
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

    await tester.enterText(find.byType(TextField), 'New Profile Name');
    await tester.tap(find.text('Enregistrer le nom'));
    await tester.pumpAndSettle();

    expect(find.text('New Profile Name'), findsOneWidget);
    expect(settings.fullName, 'New Profile Name');
  });
}

class _EmptyProfileRepository implements ProfileRepository {
  @override
  Future<ProfileModel?> getProfileById(String userId) async => null;
}
