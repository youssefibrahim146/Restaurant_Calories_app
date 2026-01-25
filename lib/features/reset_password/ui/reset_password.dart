import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/features/reset_password/data/models/reset_password_arguments.dart';
import 'package:restaurant_calorie/features/reset_password/ui/widgets/reset_password_bloc_listener.dart';

import '../../../core/widgets/common_app_bar.dart';
import '../logic/reset_password_cubit.dart';

class ResetPassword extends StatelessWidget {
  final ResetPasswordArguments arguments;

  const ResetPassword({super.key, required this.arguments});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: AppStrings.resetPassword),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(AppStrings.generateNewPassword, style: TextStyles.font20SemiBold),
            6.margin,
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 30),
              child: Text(
                textAlign: TextAlign.center,
                AppStrings.enterYourNewPasswordHere,
                style: TextStyles.font14.copyWith(color: ColorsManager.gray),
              ),
            ),
            16.margin,
            Form(
              key: context.read<ResetPasswordCubit>().formKey,
              child: AppTextFormField(
                controller: context.read<ResetPasswordCubit>().passwordController,
                keyboardType: TextInputType.visiblePassword,
                hintText: AppStrings.enterPassword,
                icon: AppAssets.lock,
                isPasswordField: true,
              ),
            ),
            180.margin,
            AppButton(
              buttonText: AppStrings.reset,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context.read<ResetPasswordCubit>().validateThenResetPassword(
                  arguments.otp,
                  arguments.email,
                );
              },
            ),
            ResetPasswordBlocListener(),
          ],
        ),
      ),
    );
  }
}
