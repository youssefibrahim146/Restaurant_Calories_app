import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_text_faild.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.changePassword,
          style: TextStyles.font20SemiBold.copyWith(
            fontWeight: FontWeight.w600,
            color: Color(0xFF101010),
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
        actions: [
          InkWell(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(AppStrings.group2),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              16.margin,
              Row(
                children: [
                  SvgPicture.asset(AppStrings.security),
                  4.margin,
                  Text(
                    AppStrings.foryoursecurity,
                    style: TextStyles.font18SemiBold.copyWith(
                      color: Color(0xFF252725),
                    ),
                  ),
                ],
              ),
              12.margin,
              Text(
                AppStrings.changepassword2,
                style: TextStyles.font14Regulatr.copyWith(
                  color: Color(0xFF6D6F6B),
                ),
              ),
              26.margin,
              Text(
                AppStrings.changepassword3,
                style: TextStyles.font14Regulatr.copyWith(
                  color: Color(0xFF6D6F6B),
                ),
              ),
              6.margin,
              Text(
                AppStrings.changepassword5,
                style: TextStyles.font14Regulatr.copyWith(
                  color: Color(0xFF6D6F6B),
                ),
              ),
              50.margin,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.oldPassword,
                    style: TextStyles.font16Medium.copyWith(
                      color: Color(0xFF252725),
                    ),
                  ),
                  6.margin,
                  ProfileTextFaild(
                    hintText: 'Enter your password',
                    image: SvgPicture.asset(AppStrings.eye, fit: BoxFit.none),
                  ),
                ],
              ),
              16.margin,

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.newPassword,
                    style: TextStyles.font16Medium.copyWith(
                      color: Color(0xFF252725),
                    ),
                  ),
                  const SizedBox(height: 6),
                  ProfileTextFaild(
                    hintText: 'Enter your password',
                    image: SvgPicture.asset(
                      AppStrings.eyeSlash,
                      fit: BoxFit.none,
                    ),
                  ),
                  35.margin,
                  AppButton(
                    buttonText: AppStrings.change,

                    buttonWidth: MediaQuery.of(context).size.width,
                    onPressed: () {
                      context.showAppDialog(
                        icon: AppStrings.done,
                        title: AppStrings.passwordChangedSuccessfully,
                        message: AppStrings.passwordChangedSuccessfully2,
                        onConfirmTap: () {
                          context.pushNamed(Routes.profile);
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
