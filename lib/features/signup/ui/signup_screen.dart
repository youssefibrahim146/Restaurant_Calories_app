import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../../../core/widgets/auth_header.dart';
import '../../../core/widgets/heda_widget.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
                                AppStrings.signUp,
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
                                  AppStrings.signUpMessage,
                                  textAlign: TextAlign.center,
                                  style: TextStyles.font14.copyWith(
                                    color: const Color(0xFF6D6F6B),
                                  ),
                                ),
                              ),
                              16.margin,
                              AppTextFormField(
                                hintText: AppStrings.enterEmail,
                                icon: AppStrings.email,
                              ),
                              12.margin,
                              AppTextFormField(
                                hintText: AppStrings.enterPassword,
                                icon: AppStrings.lock,
                                isPasswordField: true,
                              ),
                              12.margin,
                              AppTextFormField(
                                hintText: AppStrings.confirmPassword,
                                icon: AppStrings.lock,
                                isPasswordField: true,
                              ),
                              16.margin,
                              Row(
                                children: [
                                  Checkbox(
                                    value: true,
                                    onChanged: (value) {},
                                    activeColor: const Color(0xFF378237),
                                    checkColor: Colors.white,
                                    side: const BorderSide(
                                      color: Color(0xFFE7E7E6),
                                      width: 2,
                                    ),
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
                                              decorationColor: const Color(
                                                0xFF306C30,
                                              ),
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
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
                                onPressed: () {},
                                buttonWidth: MediaQuery.of(context).size.width,
                              ),
                              const Spacer(),
                              RichText(
                                text: TextSpan(
                                  text: AppStrings.alreadyHaveAccount,
                                  style: TextStyles.font14.copyWith(
                                    color: const Color(0xFF6D6F6B),
                                  ),
                                  children: [
                                    TextSpan(
                                      text: AppStrings.login,
                                      style: TextStyles.font14.copyWith(
                                        color: const Color(0xFF378237),
                                        decoration: TextDecoration.underline,
                                        decorationColor: const Color(
                                          0xFF378237,
                                        ),
                                        decorationThickness: 2,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () =>
                                            context.pushReplacementNamed(
                                              Routes.loginScreen,
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                              16.margin,
                              const HedaWidget(),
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
