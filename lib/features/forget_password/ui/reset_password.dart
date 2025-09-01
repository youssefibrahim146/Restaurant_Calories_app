import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white12,
        title: Text(AppStrings.resetPassword, style: TextStyles.font20SemiBold),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Image.asset(AppStrings.arrowleft),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 180),
              Text(
                AppStrings.generateNewPassword,
                style: TextStyles.font20SemiBold,
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(right: 40, left: 60),
                child: Text(
                  textAlign: TextAlign.center,
                  AppStrings
                      .enteryournewpasswordhereandmakeitdifferentfromprevious,
                  style: TextStyles.font14.copyWith(color: ColorsManager.gray),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: AppTextFormField(
                  hintText: AppStrings.enterPassword,
                  icon: AppStrings.lock,
                  isPasswordField: true,
                ),
              ),
              SizedBox(height: 150),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: AppButton(
                    buttonText: AppStrings.reset,
                    onPressed: () {
                      context.pushNamed(Routes.resetPasswordDone);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
