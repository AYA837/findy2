import 'package:flutter_test/flutter_test.dart';
import 'package:hello_ensia/features/profile/profile_model.dart';

void main() {
  test('reads and serializes the public.profiles columns', () {
    final model = ProfileModel.fromJson({
      'id': '0c5baafe-e38b-484e-bf0f-19ac93c06a30',
      'full_name': 'Findy User',
      'email': 'user@example.com',
      'phone': null,
      'role': 'user',
      'profile_image': null,
      'created_at': '2026-01-02T03:04:05.000Z',
      'updated_at': '2026-02-03T04:05:06.000Z',
    });

    expect(model.id, '0c5baafe-e38b-484e-bf0f-19ac93c06a30');
    expect(model.fullName, 'Findy User');
    expect(model.email, 'user@example.com');
    expect(model.phone, isNull);
    expect(model.role, 'user');
    expect(model.profileImage, isNull);
    expect(model.createdAt, DateTime.utc(2026, 1, 2, 3, 4, 5));
    expect(model.updatedAt, DateTime.utc(2026, 2, 3, 4, 5, 6));
    expect(model.toJson()['phone'], isNull);
    expect(model.toJson().keys, {
      'id',
      'full_name',
      'email',
      'phone',
      'role',
      'profile_image',
      'created_at',
      'updated_at',
    });
  });

  test('rejects missing required schema values', () {
    expect(() => ProfileModel.fromJson({}), throwsA(isA<FormatException>()));
  });
}
