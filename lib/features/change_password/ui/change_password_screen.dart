import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';

import '../../../core/widgets/app_text_form_field.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.changePassword,
        actionIcon: SvgPicture.asset(
          AppStrings.changePasswordIcon,
          colorFilter: ColorFilter.mode(const Color(0xFF306C30), BlendMode.srcIn),
          width: 24,
          height: 24,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.margin,
            Row(
              children: [
                SvgPicture.asset(AppStrings.security, width: 24, height: 24),
                4.margin,
                Text(
                  AppStrings.forYourSecurity,
                  style: TextStyles.font18SemiBold.copyWith(color: Color(0xFF252725)),
                ),
              ],
            ),
            12.margin,
            Text(
              AppStrings.passwordRules,
              style: TextStyles.font14.copyWith(color: ColorsManager.gray),
            ),
            62.margin,
            _buildTextFormFieldWithLabel(AppStrings.oldPassword),
            16.margin,
            _buildTextFormFieldWithLabel(AppStrings.newPassword),
            32.margin,
            AppButton(
              buttonText: AppStrings.change,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context.showAppDialog(
                  icon: AppStrings.done,
                  title: AppStrings.passwordChangedSuccessfully,
                  message: AppStrings.passwordChangedMessage,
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

  Widget _buildTextFormFieldWithLabel(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyles.font16Medium.copyWith(color: Color(0xFF252725))),
        4.margin,
        SizedBox(
          height: 40,
          child: AppTextFormField(
            filled: false,
            borderRadius: 4,
            borderColor: const Color(0xFFE7E7E6),
            isPasswordField: true,
          ),
        ),
      ],
    );
  }
}
