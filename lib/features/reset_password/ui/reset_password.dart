import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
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
        title: Text(
          AppStrings.resetPassword,
          style: TextStyles.font20SemiBold.copyWith(
            color: const Color(0xFF101010),
          ),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(AppStrings.arrowLeft),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.generateNewPassword,
              style: TextStyles.font20SemiBold,
            ),
            6.margin,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                textAlign: TextAlign.center,
                AppStrings
                    .enteryournewpasswordhereandmakeitdifferentfromprevious,
                style: TextStyles.font14.copyWith(color: ColorsManager.gray),
              ),
            ),
            16.margin,
            AppTextFormField(
              hintText: AppStrings.enterPassword,
              icon: AppStrings.lock,
              isPasswordField: true,
            ),
            180.margin,
            AppButton(
              buttonText: AppStrings.reset,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context.showAppDialog(
                  icon: AppStrings.done,
                  title: AppStrings.passwordReset,
                  message: AppStrings.passwordResetMessage,
                  onConfirmTap: () {
                    context.pop();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
