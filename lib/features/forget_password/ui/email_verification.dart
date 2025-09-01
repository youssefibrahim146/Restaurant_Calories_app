import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';

class EmailVerification extends StatelessWidget {
  EmailVerification({super.key});
  final TextEditingController pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 52,
      height: 52,
      textStyle: TextStyles.font20SemiBold,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorsManager.maincolors),
      ),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white12,
        title: Text(
          AppStrings.emailVerification,
          style: TextStyles.font20SemiBold,
        ),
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
                AppStrings.enterYourCodeHere,
                style: TextStyles.font20SemiBold,
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(right: 50, left: 60),
                child: Text(
                  textAlign: TextAlign.center,
                  AppStrings.enterthe6digitcodethatsendtoyouremailaddress,
                  style: TextStyles.font14.copyWith(color: ColorsManager.gray),
                ),
              ),
              SizedBox(height: 20),
              Pinput(
                controller: pinController,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                onCompleted: (pin) {
                  pinController.text = pin;
                },
              ),
              SizedBox(height: 150),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: AppButton(
                    buttonText: AppStrings.verify,
                    onPressed: () {
                      context.pushNamed(Routes.resetPassword);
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
