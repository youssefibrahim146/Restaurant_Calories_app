import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/features/edit_profile/data/models/update_profile_request.dart';
import 'package:restaurant_calorie/features/edit_profile/data/models/update_user_request.dart';
import 'package:restaurant_calorie/features/edit_profile/data/repo/edit_profile_repo.dart';

import '../../../core/networking/api_result.dart';
import '../../../core/shared/profile/models/profile_response.dart';
import '../../../core/shared/user/logic/user_cubit.dart';
import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  final EditProfileRepo _repo;
  final ProfileCubit _profileCubit;
  final UserCubit _userCubit;

  EditProfileCubit(this._repo, this._profileCubit, this._userCubit)
    : super(EditProfileState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  void _updateProfile() async {
    emit(EditProfileState.loading());
    final id = await _userCubit.getUserId();

    if (id == null) {
      emit(EditProfileState.error("User id not found"));
      return;
    }

    final results = await Future.wait([
      _repo.updateUser(UpdateUserRequest(fullName: nameController.text.trim()), id),
      _repo.updateProfile(
        UpdateProfileRequest(
          username: usernameController.text.trim(),
          location: locationController.text.trim(),
        ),
      ),
    ]);

    final updateProfileResult = results[1] as ApiResult<ProfileResponse>;

    updateProfileResult.when(
      success: (data) {
        _profileCubit.emitProfileSuccess(data);
        emit(EditProfileState.success());
      },
      failure: (error) => emit(EditProfileState.error(error.message!)),
    );
  }

  void validateThenUpdate() {
    if (formKey.currentState!.validate()) {
      _updateProfile();
    }
  }

  @override
  Future<void> close() async {
    formKey.currentState?.dispose();
    nameController.dispose();
    usernameController.dispose();
    locationController.dispose();
    await super.close();
  }
}
