import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class PasswordResetDone extends StatelessWidget {
  const PasswordResetDone({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 250),
              Image.asset(AppStrings.doneAuth),
              SizedBox(height: 10),
              Text(AppStrings.passwordReset, style: TextStyles.font20SemiBold),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(right: 40, left: 60),
                child: Text(
                  textAlign: TextAlign.center,
                  AppStrings.passwordReset2,
                  style: TextStyles.font14.copyWith(color: ColorsManager.gray),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
