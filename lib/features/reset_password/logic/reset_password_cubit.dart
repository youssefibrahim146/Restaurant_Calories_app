import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/features/reset_password/logic/reset_password_state.dart';

import '../data/models/reset_password_request_body.dart';
import '../data/repo/reset_password_repo.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordRepo _resetPasswordRepo;

  ResetPasswordCubit(this._resetPasswordRepo)
    : super(const ResetPasswordState.initial());

  final formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();

  void _resetPassword(String token, String email) async {
    emit(const ResetPasswordState.loading());
    final response = await _resetPasswordRepo.resetPassword(
      ResetPasswordRequestBody(
        email: email,
        otp: token,
        newPassword: passwordController.text,
      ),
    );

    response.when(
      success: (data) {
        emit(const ResetPasswordState.success());
      },
      failure: (error) => emit(ResetPasswordState.error(error.message!)),
    );
  }

  void validateThenResetPassword(String token, String email) {
    if (formKey.currentState!.validate()) {
      _resetPassword(token, email);
    }
  }
}
