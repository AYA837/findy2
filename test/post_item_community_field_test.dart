import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/features/items/post_found_item_screen.dart';
import 'package:hello_ensia/features/items/post_lost_item_screen.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

Widget _localizedApp(Widget home) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  testWidgets('lost-item form requires a community name', (tester) async {
    await tester.pumpWidget(_localizedApp(const PostLostItemScreen()));

    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Post lost item'));
    await tester.pumpAndSettle();

    expect(find.text('Community name'), findsOneWidget);
    expect(find.text('Community name is required'), findsOneWidget);
  });

  testWidgets('found-item form requires a community name', (tester) async {
    await tester.pumpWidget(_localizedApp(const PostFoundItemScreen()));

    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Post found item'));
    await tester.pumpAndSettle();

    expect(find.text('Community name'), findsOneWidget);
    expect(find.text('Community name is required'), findsOneWidget);
  });
}
