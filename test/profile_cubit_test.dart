import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/features/profile/profile_cubit.dart';
import 'package:hello_ensia/features/profile/profile_model.dart';
import 'package:hello_ensia/features/profile/profile_repository.dart';

void main() {
  final profile = ProfileModel(
    id: '0c5baafe-e38b-484e-bf0f-19ac93c06a30',
    fullName: 'Findy User',
    email: null,
    phone: null,
    role: 'user',
    profileImage: null,
    createdAt: DateTime.utc(2026, 1, 2),
    updatedAt: DateTime.utc(2026, 1, 2),
  );

  test('loads a profile using the explicitly supplied id', () async {
    final repository = _FakeProfileRepository(profile: profile);
    final cubit = ProfileCubit(repository);
    addTearDown(cubit.close);

    await cubit.loadProfile(profile.id);

    expect(repository.requestedIds, [profile.id]);
    expect(cubit.state, isA<ProfileLoaded>());
    expect((cubit.state as ProfileLoaded).profile.fullName, 'Findy User');
  });

  test('represents a missing profile without crashing', () async {
    final cubit = ProfileCubit(_FakeProfileRepository());
    addTearDown(cubit.close);

    await cubit.loadProfile(profile.id);

    expect(cubit.state, isA<ProfileError>());
    expect((cubit.state as ProfileError).profileNotFound, isTrue);
  });

  test('represents a missing authenticated user', () async {
    final cubit = ProfileCubit(
      _FakeProfileRepository(profile: profile),
      currentUserIdProvider: () => null,
    );
    addTearDown(cubit.close);

    await cubit.loadCurrentUserProfile();

    expect(cubit.state, isA<ProfileUnauthenticated>());
  });

  test('converts repository failures into an error state', () async {
    final cubit = ProfileCubit(
      _FakeProfileRepository(
        error: const ProfileRepositoryException(
          failure: ProfileRepositoryFailure.network,
          message: 'Network unavailable.',
          cause: 'offline',
        ),
      ),
    );
    addTearDown(cubit.close);

    await cubit.loadProfile(profile.id);

    expect(cubit.state, isA<ProfileError>());
    expect((cubit.state as ProfileError).message, 'Network unavailable.');
  });
}

class _FakeProfileRepository implements ProfileRepository {
  _FakeProfileRepository({this.profile, this.error});

  final ProfileModel? profile;
  final Object? error;
  final requestedIds = <String>[];

  @override
  Future<ProfileModel?> getProfileById(String userId) async {
    requestedIds.add(userId);
    if (error != null) throw error!;
    return profile;
  }
}
