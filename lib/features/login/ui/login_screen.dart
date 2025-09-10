import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/heda_widget.dart';
import 'package:restaurant_calorie/features/login/ui/widgets/login_bloc_listener.dart';

import '../../../core/theming/colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/auth_header.dart';
import '../../../core/widgets/email_and_password_fields.dart';
import '../logic/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const AuthHeader(),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                            color: Color(0xFFFBFBFB),
                          ),
                          child: Column(
                            children: [
                              Text(
                                AppStrings.login,
                                style: TextStyles.font20SemiBold.copyWith(
                                  color: const Color(0xFF252725),
                                ),
                              ),
                              6.margin,
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                ),
                                child: Text(
                                  AppStrings.loginMessage,
                                  textAlign: TextAlign.center,
                                  style: TextStyles.font14.copyWith(
                                    color: const Color(0xFF6D6F6B),
                                  ),
                                ),
                              ),
                              16.margin,
                              EmailAndPasswordFields(
                                formKey: context.read<LoginCubit>().formKey,
                                emailController: context
                                    .read<LoginCubit>()
                                    .emailController,
                                passwordController: context
                                    .read<LoginCubit>()
                                    .passwordController,
                              ),
                              4.margin,
                              Row(
                                children: [
                                  Checkbox(
                                    value: true,
                                    onChanged: (value) {},
                                    activeColor: ColorsManager.primary,
                                    checkColor: Colors.white,
                                    side: const BorderSide(
                                      color: Color(0xFFE7E7E6),
                                      width: 2,
                                    ),
                                  ),
                                  Text(
                                    AppStrings.rememberMe,
                                    style: TextStyles.font14.copyWith(
                                      color: const Color(0xFF888A86),
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {
                                      context.pushNamed(Routes.forgetPasswordScreen);
                                    },
                                    child: Text(
                                      AppStrings.forgotPasswordQuestion,
                                      style: TextStyles.font14.copyWith(
                                        color: const Color(0xFF306C30),
                                        decoration: TextDecoration.underline,
                                        decorationColor: const Color(
                                          0xFF306C30,
                                        ),
                                        decorationThickness: 2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              AppButton(
                                buttonText: AppStrings.login,
                                onPressed: () {
                                  context
                                      .read<LoginCubit>()
                                      .validateThenLogin();
                                },
                                buttonWidth: MediaQuery.of(context).size.width,
                              ),
                              const Spacer(),
                              RichText(
                                text: TextSpan(
                                  text: AppStrings.dontHaveAccount,
                                  style: TextStyles.font14.copyWith(
                                    color: const Color(0xFF6D6F6B),
                                  ),
                                  children: [
                                    TextSpan(
                                      text: AppStrings.signUp,
                                      style: TextStyles.font14.copyWith(
                                        color: ColorsManager.primary,
                                        decoration: TextDecoration.underline,
                                        decorationColor: ColorsManager.primary,
                                        decorationThickness: 2,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () =>
                                            context.pushReplacementNamed(
                                              Routes.signupScreen,
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                              16.margin,
                              const HedaWidget(),
                              LoginBlocListener(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
