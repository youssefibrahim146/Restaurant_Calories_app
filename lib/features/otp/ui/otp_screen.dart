import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pinput/pinput.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/features/reset_password/data/models/reset_password_arguments.dart';

class OtpScreen extends StatelessWidget {
  final String email;

  OtpScreen({super.key, required this.email});

  final TextEditingController pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 52,
      height: 52,
      textStyle: TextStyles.font20SemiBold,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorsManager.primary),
      ),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.emailVerification, style: TextStyles.font20SemiBold),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsetsDirectional.all(12),
            child: SvgPicture.asset(AppAssets.arrowLeft, matchTextDirection: true),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(AppStrings.enterYourCodeHere, style: TextStyles.font20SemiBold),
            6.margin,
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 50),
              child: Text(
                textAlign: TextAlign.center,
                AppStrings.enterThe6digitcodethatsendtoyouremailaddress,
                style: TextStyles.font14.copyWith(color: ColorsManager.gray),
              ),
            ),
            24.margin,
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
              child: Pinput(
                controller: pinController,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                onCompleted: (pin) {
                  pinController.text = pin;
                },
              ),
            ),
            180.margin,
            AppButton(
              buttonText: AppStrings.verify,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context.pushNamed(
                  Routes.resetPasswordScreen,
                  arguments: ResetPasswordArguments(email: email, otp: pinController.text),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
