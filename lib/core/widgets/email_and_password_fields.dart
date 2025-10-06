import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../helpers/app_regex.dart';
import '../helpers/constants.dart';
import 'app_text_form_field.dart';

class EmailAndPasswordFields extends StatelessWidget {
  final Key formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController? confirmPasswordController;

  const EmailAndPasswordFields({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    this.confirmPasswordController,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AppTextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            hintText: AppStrings.enterEmail,
            icon: AppAssets.email,
            validator: (text) {
              if (text == null ||
                  text.isEmpty ||
                  !AppRegex.isEmailValid(text)) {
                return AppStrings.pleaseEnterAValidEmail;
              }
              return null;
            },
          ),
          12.margin,
          AppTextFormField(
            controller: passwordController,
            keyboardType: TextInputType.visiblePassword,
            hintText: AppStrings.enterPassword,
            icon: AppAssets.lock,
            isPasswordField: true,
          ),
          if (confirmPasswordController != null) 12.margin,
          if (confirmPasswordController != null)
            AppTextFormField(
              controller: confirmPasswordController,
              keyboardType: TextInputType.visiblePassword,
              hintText: AppStrings.confirmPassword,
              icon: AppAssets.lock,
              isPasswordField: true,
              isConfirmPasswordField: true,
              validator: (value) {
                if (confirmPasswordController != null &&
                    passwordController.text != value) {
                  return AppStrings.passwordDoesNotMatch;
                }
                return null;
              },
            ),
        ],
      ),
    );
  }
}
