import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/change_password/logic/change_password_cubit.dart';

import '../../../core/widgets/app_text_form_field.dart';
import 'widgets/change_password_bloc_listener.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.changePassword,
        actionIcon: SvgPicture.asset(
          AppAssets.changePasswordIcon,
          colorFilter: ColorFilter.mode(const Color(0xFF306C30), BlendMode.srcIn),
          width: 24,
          height: 24,
          matchTextDirection: true,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.margin,
            Row(
              children: [
                SvgPicture.asset(
                  AppAssets.security,
                  width: 24,
                  height: 24,
                  matchTextDirection: true,
                ),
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
            Form(
              key: context.read<ChangePasswordCubit>().formKey,
              child: Column(
                children: [
                  _buildTextFormFieldWithLabel(
                    AppStrings.oldPassword,
                    context.read<ChangePasswordCubit>().oldPasswordController,
                  ),
                  16.margin,
                  _buildTextFormFieldWithLabel(
                    AppStrings.newPassword,
                    context.read<ChangePasswordCubit>().newPasswordController,
                  ),
                ],
              ),
            ),
            32.margin,
            AppButton(
              buttonText: AppStrings.change,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context.read<ChangePasswordCubit>().validateThenChangePassword();
              },
            ),
            ChangePasswordBlocListener(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormFieldWithLabel(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyles.font16Medium.copyWith(color: Color(0xFF252725))),
        4.margin,
        AppTextFormField(
          controller: controller,
          filled: false,
          borderRadius: 4,
          borderColor: const Color(0xFFE7E7E6),
          isPasswordField: true,
        ),
      ],
    );
  }
}
