import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import '../data/models/forgot_password_request_body.dart';
import '../data/repo/forgot_password_repo.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordRepo _forgotPasswordRepo;

  ForgotPasswordCubit(this._forgotPasswordRepo) : super(const ForgotPasswordState.initial());

  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  void _forgotPassword() async {
    emit(ForgotPasswordState.loading());
    final response = await _forgotPasswordRepo.forgotPassword(
      ForgotPasswordRequestBody(email: emailController.text),
    );

    response.when(
      success: (data) {
        emit(ForgotPasswordState.success(data.data!.message, emailController.text));
      },
      failure: (error) => emit(ForgotPasswordState.error(error.message!)),
    );
  }

  void validateThenForgotPassword() {
    if (formKey.currentState!.validate()) {
      _forgotPassword();
    }
  }
}
