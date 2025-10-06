import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/models/update_user_request.dart';
import 'package:restaurant_calorie/core/shared/user/repo/edit_profile_repo.dart';

import 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final EditProfileRepo _repo;
  final UserCubit _userCubit;

  ChangePasswordCubit(this._repo, this._userCubit) : super(ChangePasswordState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();

  void _changePassword() async {
    emit(ChangePasswordState.loading());

    final id = await _userCubit.getUserId();

    if (id == null) {
      emit(ChangePasswordState.error("User id not found"));
      return;
    }

    final response = await _repo.updateUser(
      UpdateUserRequest(password: newPasswordController.text.trim()),
      id,
    );

    response.when(
      success: (data) => emit(ChangePasswordState.success()),
      failure: (error) => emit(ChangePasswordState.error(error.message!)),
    );
  }

  void validateThenChangePassword() {
    if (formKey.currentState!.validate()) {
      _changePassword();
    }
  }

  Future<void> close() async {
    formKey.currentState?.dispose();
    newPasswordController.dispose();
    oldPasswordController.dispose();
    await super.close();
  }
}
