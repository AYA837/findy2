import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/features/profile/profile_repository.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  const profileJson = {
    'id': '0c5baafe-e38b-484e-bf0f-19ac93c06a30',
    'full_name': 'Findy User',
    'email': 'user@example.com',
    'phone': null,
    'role': 'user',
    'profile_image': null,
    'created_at': '2026-01-02T03:04:05.000Z',
    'updated_at': '2026-02-03T04:05:06.000Z',
  };

  test('selects one profile by id and parses it', () async {
    final client = SupabaseClient(
      'https://findy-test.supabase.co',
      'test-publishable-key',
      httpClient: MockClient((request) async {
        expect(request.url.path, '/rest/v1/profiles');
        expect(request.url.queryParameters['id'], 'eq.${profileJson['id']}');
        return http.Response(
          jsonEncode(profileJson),
          200,
          headers: {'content-type': 'application/json'},
          request: request,
        );
      }),
    );
    addTearDown(client.dispose);

    final repository = ProfileRepository(client: client);
    final profile = await repository.getProfileById(profileJson['id']!);

    expect(profile?.fullName, 'Findy User');
    expect(profile?.role, 'user');
  });

  test('returns null when the user has no visible profile row', () async {
    final client = SupabaseClient(
      'https://findy-test.supabase.co',
      'test-publishable-key',
      httpClient: MockClient(
        (request) async => http.Response(
          '[]',
          200,
          headers: {'content-type': 'application/json'},
          request: request,
        ),
      ),
    );
    addTearDown(client.dispose);

    expect(
      await ProfileRepository(
        client: client,
      ).getProfileById(profileJson['id']!),
      isNull,
    );
  });

  test('wraps Supabase failures without hiding their category', () async {
    final client = SupabaseClient(
      'https://findy-test.supabase.co',
      'test-publishable-key',
      httpClient: MockClient(
        (request) async => http.Response(
          jsonEncode({'message': 'permission denied', 'code': '42501'}),
          403,
          headers: {'content-type': 'application/json'},
          request: request,
        ),
      ),
    );
    addTearDown(client.dispose);

    await expectLater(
      ProfileRepository(client: client).getProfileById(profileJson['id']!),
      throwsA(
        isA<ProfileRepositoryException>().having(
          (error) => error.failure,
          'failure',
          ProfileRepositoryFailure.database,
        ),
      ),
    );
  });
}
