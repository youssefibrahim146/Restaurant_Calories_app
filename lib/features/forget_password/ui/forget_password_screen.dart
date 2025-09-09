import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/forget_password/ui/widgets/forgot_password_bloc_listener.dart';

import '../../../core/helpers/app_regex.dart';
import '../logic/forgot_password_cubit.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: AppStrings.forgotPassword),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(AppStrings.mailAddressHere, style: TextStyles.font20SemiBold),
            6.margin,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                textAlign: TextAlign.center,
                AppStrings.enteryouremailaddressassociatedwithyouraccount,
                style: TextStyles.font14.copyWith(color: ColorsManager.gray),
              ),
            ),
            16.margin,
            Form(
              key: context.read<ForgotPasswordCubit>().formKey,
              child: AppTextFormField(
                controller: context.read<ForgotPasswordCubit>().emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: AppStrings.enterEmail,
                icon: AppStrings.email,
                validator: (text) {
                  if (text == null ||
                      text.isEmpty ||
                      !AppRegex.isEmailValid(text)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
            ),
            180.margin,
            AppButton(
              buttonText: AppStrings.next,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context
                    .read<ForgotPasswordCubit>()
                    .validateThenForgotPassword();
              },
            ),
            ForgotPasswordBlocListener(),
          ],
        ),
      ),
    );
  }
}
