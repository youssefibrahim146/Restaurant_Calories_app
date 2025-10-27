import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/features/signup/data/models/signup_request_body.dart';
import 'package:restaurant_calorie/features/signup/logic/signup_state.dart';

import '../data/repo/signup_repo.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo _signupRepo;

  SignupCubit(this._signupRepo) : super(const SignupState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  void toggleAgree(bool? value) {
    emit(state.copyWith(agree: value ?? false));
  }

  void _signup() async {
    emit(SignupState.loading(agree: state.agree));
    final response = await _signupRepo.signup(
      SignupRequestBody(
        fullName: _extractUsernameFromEmail(emailController.text),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );

    response.when(
      success: (_) {
        emit(SignupState.loaded(agree: state.agree));
      },
      failure: (error) => emit(SignupState.error(error.message!, agree: state.agree)),
    );
  }

  String _extractUsernameFromEmail(String email) {
    return email.split('@')[0];
  }

  void validateThenSignup(VoidCallback onAgreeNotSelected) {
    if (!state.agree) {
      onAgreeNotSelected();
      return;
    }
    if (formKey.currentState!.validate() && state.agree) {
      _signup();
    }
  }

  @override
  Future<void> close() async {
    formKey.currentState?.dispose();
    emailController.dispose();
    passwordController.dispose();
    await super.close();
  }
}
