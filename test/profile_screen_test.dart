import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/features/profile/profile_model.dart';
import 'package:hello_ensia/features/profile/profile_repository.dart';
import 'package:hello_ensia/features/profile/profile_screen.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('renders profile fields loaded by ProfileCubit', (tester) async {
    const profileId = '0c5baafe-e38b-484e-bf0f-19ac93c06a30';
    final repository = _ProfileRepository(
      ProfileModel(
        id: profileId,
        fullName: 'Findy User',
        email: 'user@example.com',
        phone: '+123456789',
        role: 'admin',
        profileImage: null,
        createdAt: DateTime.utc(2026, 1, 2),
        updatedAt: DateTime.utc(2026, 1, 2),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: ProfilePage(userId: profileId, repository: repository),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Findy User'), findsOneWidget);
    expect(find.text('user@example.com'), findsOneWidget);
    expect(find.text('Phone: +123456789'), findsOneWidget);
    expect(find.text('Role: admin'), findsOneWidget);
  });
}

class _ProfileRepository implements ProfileRepository {
  _ProfileRepository(this.profile);

  final ProfileModel profile;

  @override
  Future<ProfileModel?> getProfileById(String userId) async => profile;
}
