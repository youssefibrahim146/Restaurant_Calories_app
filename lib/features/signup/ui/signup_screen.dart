import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/email_and_password_fields.dart';
import 'package:restaurant_calorie/features/signup/logic/signup_state.dart';
import 'package:restaurant_calorie/features/signup/ui/widgets/signup_bloc_listener.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/colors.dart';
import '../../../core/theming/styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../../../core/widgets/auth_header.dart';
import '../../../core/widgets/heda_widget.dart';
import '../logic/signup_cubit.dart';

class SignupScreen extends StatelessWidget {
  final int? desiredIndex;

  const SignupScreen({super.key, this.desiredIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const AuthHeader(),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsetsDirectional.all(16),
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
                                AppStrings.signUp,
                                style: TextStyles.font20SemiBold.copyWith(
                                  color: const Color(0xFF252725),
                                ),
                              ),
                              6.margin,
                              Padding(
                                padding: const EdgeInsetsDirectional.symmetric(horizontal: 30),
                                child: Text(
                                  AppStrings.signUpMessage,
                                  textAlign: TextAlign.center,
                                  style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                                ),
                              ),
                              16.margin,
                              EmailAndPasswordFields(
                                formKey: context.read<SignupCubit>().formKey,
                                emailController: context.read<SignupCubit>().emailController,
                                passwordController: context.read<SignupCubit>().passwordController,
                                confirmPasswordController: context
                                    .read<SignupCubit>()
                                    .confirmPasswordController,
                              ),
                              16.margin,
                              Row(
                                children: [
                                  BlocBuilder<SignupCubit, SignupState>(
                                    builder: (context, state) {
                                      return Checkbox(
                                        value: state.agree,
                                        onChanged: (value) =>
                                            context.read<SignupCubit>().toggleAgree(value),
                                        activeColor: ColorsManager.primary,
                                        checkColor: Colors.white,
                                        side: const BorderSide(color: Color(0xFFE7E7E6), width: 2),
                                      );
                                    },
                                  ),
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        text: AppStrings.youAgreeToOur,
                                        style: TextStyles.font12.copyWith(
                                          color: const Color(0xFF888A86),
                                        ),
                                        children: [
                                          TextSpan(
                                            text: AppStrings.termsAndConditions,
                                            style: TextStyles.font12.copyWith(
                                              color: const Color(0xFF306C30),
                                              decorationThickness: 2,
                                              decorationColor: const Color(0xFF306C30),
                                              decoration: TextDecoration.underline,
                                            ),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () async {
                                                final Uri url = Uri.parse(
                                                  "https://docs.google.com/document/d/1VekTrdA2wF03jNT2ArT7QAHQnXhp0i7sXUxu3gnacJU/edit?usp=sharing",
                                                );
                                                if (!await launchUrl(
                                                  url,
                                                  mode: LaunchMode.externalApplication,
                                                )) {
                                                  throw Exception('Could not launch $url');
                                                }
                                              },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              18.margin,
                              AppButton(
                                buttonText: AppStrings.signUp,
                                onPressed: () {
                                  context.read<SignupCubit>().validateThenSignup(() {
                                    AppStrings.agreeToOurTermsAndConditions.showToast;
                                  });
                                },
                                buttonWidth: MediaQuery.of(context).size.width,
                              ),
                              const Spacer(),
                              RichText(
                                text: TextSpan(
                                  text: AppStrings.alreadyHaveAccount,
                                  style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                                  children: [
                                    TextSpan(
                                      text: AppStrings.login,
                                      style: TextStyles.font14.copyWith(
                                        color: ColorsManager.primary,
                                        decoration: TextDecoration.underline,
                                        decorationColor: ColorsManager.primary,
                                        decorationThickness: 2,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () => context.pushReplacementNamed(
                                          Routes.loginScreen,
                                          arguments: desiredIndex,
                                        ),
                                    ),
                                  ],
                                ),
                              ),
                              16.margin,
                              const HedaWidget(),
                              SignupBlocListener(desiredIndex: desiredIndex),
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
