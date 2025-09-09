import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';

import '../../../core/shared/user/logic/user_cubit.dart';
import '../data/models/login_request_body.dart';
import '../data/repo/login_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;
  final UserCubit _userCubit;

  LoginCubit(this._loginRepo, this._userCubit)
    : super(const LoginState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void _login() async {
    emit(const LoginState.loading());
    final response = await _loginRepo.login(
      LoginRequestBody(
        email: emailController.text,
        password: passwordController.text,
      ),
    );

    response.when(
      success: (data) async {
        _userCubit.saveUserToken(data.data!.token);
        emit(LoginState.success());
      },
      failure: (error) => emit(LoginState.error(error.message!)),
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
