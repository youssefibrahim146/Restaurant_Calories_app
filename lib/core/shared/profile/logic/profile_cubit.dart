import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_state.dart';
import 'package:restaurant_calorie/core/shared/profile/models/profile_response.dart';

import '../../../helpers/extensions.dart';
import '../../user/logic/user_cubit.dart';
import '../models/create_profile_request_body.dart';
import '../repo/profile_repo.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo _profileRepo;
  final UserCubit _userCubit;

  ProfileCubit(this._profileRepo, this._userCubit) : super(const ProfileState.initial());

  ProfileResponse? profile;

  void emitProfileSuccess(ProfileResponse profile) {
    this.profile = profile;
    emit(ProfileState.loaded(profile));
  }

  Future<void> loadOrCreateProfile(String email) async {
    if (profile != null) {
      emit(ProfileState.loaded(profile!));
      return;
    }
    emit(const ProfileState.loading());

    final response = await _profileRepo.getProfile();
    response.when(
      success: (data) => emit(ProfileState.loaded(data)),
      failure: (error) async {
        if (error.statusCode == 404) {
          final address = await getAddressFromLatLng(_userCubit.currentLat, _userCubit.currentLng);

          final createProfileResponse = await _profileRepo.createProfile(
            CreateProfileRequestBody(
              username: _extractUsernameFromEmail(email),
              latitude: _userCubit.currentLat,
              longitude: _userCubit.currentLng,
            ),
          );
          createProfileResponse.when(
            success: (data) {
              final updatedProfile = data.copyWith(data: data.data?.copyWith(address: address));
              profile = updatedProfile;
              emit(ProfileState.loaded(updatedProfile));
            },
            failure: (error) => emit(ProfileState.error(error.message!)),
          );
        } else {
          emit(ProfileState.error(error.message!));
        }
      },
    );
  }

  String _extractUsernameFromEmail(String email) {
    return email.split('@').first;
  }

  Future<void> getProfile() async {
    if (profile != null) {
      emit(ProfileState.loaded(profile!));
      return;
    }
    emit(const ProfileState.loading());
    final response = await _profileRepo.getProfile();
    response.when(
      success: (data) async {
        final address = await getAddressFromLatLng(_userCubit.currentLat, _userCubit.currentLng);
        final updatedProfile = data.copyWith(data: data.data?.copyWith(address: address));
        profile = updatedProfile;
        emit(ProfileState.loaded(updatedProfile));
      },
      failure: (error) => emit(ProfileState.error(error.message!)),
    );
  }

  Future<void> clearProfileState() async {
    profile = null;
    emit(const ProfileState.initial());
  }
}
