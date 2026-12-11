import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:hello_ensia/features/profile/profile_model.dart';
import 'package:hello_ensia/features/profile/profile_repository.dart';

abstract class ProfileState {
  const ProfileState();
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileLoaded extends ProfileState {
  const ProfileLoaded(this.profile);

  final ProfileModel profile;
}

class ProfileError extends ProfileState {
  const ProfileError(this.message, {this.profileNotFound = false, this.cause});

  final String message;
  final bool profileNotFound;
  final Object? cause;
}

class ProfileUnauthenticated extends ProfileState {
  const ProfileUnauthenticated();
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository, {String? Function()? currentUserIdProvider})
    : _currentUserIdProvider =
          currentUserIdProvider ??
          (() => Supabase.instance.client.auth.currentUser?.id),
      super(const ProfileInitial());

  final ProfileRepository _repository;
  final String? Function() _currentUserIdProvider;

  Future<void> loadProfile(String userId) async {
    emit(const ProfileLoading());
    try {
      final profile = await _repository.getProfileById(userId);
      if (profile == null) {
        emit(
          const ProfileError(
            'No profile was found for this user.',
            profileNotFound: true,
          ),
        );
        return;
      }
      emit(ProfileLoaded(profile));
    } on ProfileRepositoryException catch (error) {
      emit(ProfileError(error.message, cause: error));
    }
  }

  Future<void> loadCurrentUserProfile() async {
    final userId = _currentUserIdProvider();
    if (userId == null) {
      emit(const ProfileUnauthenticated());
      return;
    }
    await loadProfile(userId);
  }
}
