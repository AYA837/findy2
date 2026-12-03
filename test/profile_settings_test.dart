import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/app/app_settings.dart';
import 'package:hello_ensia/profile/profile_screen.dart';
import 'package:hello_ensia/profile/settings_screen.dart';

void main() {
  testWidgets('profile opens settings and saves the updated name', (
    tester,
  ) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      AppSettingsScope(
        settings: settings,
        child: const MaterialApp(home: ProfilePage()),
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

    await tester.drag(find.byType(ListView), const Offset(0, -450));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.light);

    await tester.enterText(find.byType(TextField), 'New Profile Name');
    await tester.tap(find.text('Save name'));
    await tester.pumpAndSettle();

    expect(find.text('New Profile Name'), findsOneWidget);
    expect(settings.fullName, 'New Profile Name');
  });
}
