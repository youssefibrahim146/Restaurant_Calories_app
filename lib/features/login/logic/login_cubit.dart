import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';

import '../../../core/shared/profile/logic/profile_cubit.dart';
import '../../../core/shared/user/logic/user_cubit.dart';
import '../data/models/login_request_body.dart';
import '../data/repo/login_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;
  final UserCubit _userCubit;
  final ProfileCubit _profileCubit;

  LoginCubit(this._loginRepo, this._userCubit, this._profileCubit)
    : super(const LoginState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void toggleRememberMe(bool? value) {
    emit(state.copyWith(rememberMe: value ?? false));
  }

  void _login() async {
    emit(LoginState.loading(rememberMe: state.rememberMe));
    final response = await _loginRepo.login(
      LoginRequestBody(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );

    response.when(
      success: (data) async {
        final token = data.data!.token;
        _userCubit.saveUserToken(token, rememberMe: state.rememberMe);
        await _profileCubit.loadOrCreateProfile(emailController.text.trim());

        emit(LoginState.success(rememberMe: state.rememberMe));
      },
      failure: (error) => emit(LoginState.error(error.message!, rememberMe: state.rememberMe)),
    );
  }

  void validateThenLogin() {
    if (formKey.currentState!.validate()) {
      _login();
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
