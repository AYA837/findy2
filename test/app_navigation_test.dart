import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/app/navbar/auth_service.dart';
import 'package:hello_ensia/features/items/post_found_item_screen.dart';
import 'package:hello_ensia/features/items/post_lost_item_screen.dart';
import 'package:hello_ensia/main.dart';
import 'package:hello_ensia/screens/communities/communities_dashboard/community_shell.dart';
import 'package:hello_ensia/screens/home/homePage.dart' hide AppColors;

Future<void> _submitLogin(
  WidgetTester tester, {
  required String email,
  required String password,
}) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), email);
  await tester.enterText(fields.at(1), password);
  await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('starts at login and opens the normal-user home', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Lost & Found'), findsOneWidget);
    await _submitLogin(tester, email: 'user@example.com', password: 'password');

    expect(find.text('Your communities'), findsOneWidget);
    expect(AuthService.instance.role, UserRole.user);
  });

  testWidgets('enterprise login opens the community dashboard', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Continue as an enterprise'));
    await tester.pumpAndSettle();

    await _submitLogin(
      tester,
      email: 'enterprise@example.com',
      password: 'password',
    );

    expect(find.byType(CommunityShell), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(AuthService.instance.role, UserRole.communityAdmin);
  });

  testWidgets('admin login opens the admin dashboard', (tester) async {
    await tester.pumpWidget(const MyApp());
    await _submitLogin(
      tester,
      email: AuthService.adminEmail,
      password: 'password',
    );

    expect(find.text('Findy Admin'), findsWidgets);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(AuthService.instance.role, UserRole.admin);

    final mainAppTab = find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Main App'),
    );
    await tester.tap(mainAppTab);
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);

    final addButton = find.descendant(
      of: find.byType(HomeBottomNavBar),
      matching: find.byIcon(Icons.add_rounded),
    );
    await tester.tap(addButton);
    await tester.pumpAndSettle();
    expect(find.text('What would you like to post?'), findsOneWidget);

    await tester.tap(find.text('I lost something'));
    await tester.pumpAndSettle();
    expect(find.byType(PostLostItemScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();
    await tester.tap(addButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('I found something'));
    await tester.pumpAndSettle();
    expect(find.byType(PostFoundItemScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    final dashboardTab = find.descendant(
      of: find.byType(HomeBottomNavBar),
      matching: find.text('Dashboard'),
    );
    await tester.tap(dashboardTab);
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsNothing);
  });
}
