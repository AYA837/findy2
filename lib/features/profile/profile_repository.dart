import 'dart:async';

import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:hello_ensia/core/config/supabase_config.dart';
import 'package:hello_ensia/features/profile/profile_model.dart';

enum ProfileRepositoryFailure { database, network, invalidData }

class ProfileRepositoryException implements Exception {
  const ProfileRepositoryException({
    required this.failure,
    required this.message,
    required this.cause,
  });

  final ProfileRepositoryFailure failure;
  final String message;
  final Object cause;

  @override
  String toString() => message;
}

class ProfileRepository {
  ProfileRepository({SupabaseClient? client})
    : _client = client ?? SupabaseConfig.client;

  final SupabaseClient _client;

  Future<ProfileModel?> getProfileById(String userId) async {
    try {
      final result = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (result == null) return null;
      return ProfileModel.fromJson(result);
    } on PostgrestException catch (error) {
      throw ProfileRepositoryException(
        failure: ProfileRepositoryFailure.database,
        message: 'Supabase could not retrieve the profile: ${error.message}',
        cause: error,
      );
    } on ClientException catch (error) {
      throw ProfileRepositoryException(
        failure: ProfileRepositoryFailure.network,
        message: 'A network error prevented profile retrieval.',
        cause: error,
      );
    } on TimeoutException catch (error) {
      throw ProfileRepositoryException(
        failure: ProfileRepositoryFailure.network,
        message: 'Profile retrieval timed out.',
        cause: error,
      );
    } on FormatException catch (error) {
      throw ProfileRepositoryException(
        failure: ProfileRepositoryFailure.invalidData,
        message: 'Supabase returned a profile with invalid data.',
        cause: error,
      );
    }
  }
}
