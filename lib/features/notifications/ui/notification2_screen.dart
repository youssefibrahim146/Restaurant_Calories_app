import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class Notification2Screen extends StatelessWidget {
  const Notification2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.notifications,
          style: TextStyles.font20SemiBold.copyWith(
            color: ColorsManager.secondaryblack,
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
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SvgPicture.asset(AppStrings.setting),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            100.margin,
            Image.asset(AppStrings.notificationss, fit: BoxFit.cover),
            10.margin,
            Padding(
              padding: EdgeInsets.only(left: 60, right: 30),
              child: Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyles.font12regular.copyWith(
                      color: Color(0xFFFF4141),
                    ),
                    children: [
                      TextSpan(text: "No new notifications "),
                      TextSpan(
                        text:
                            "for now! we'll let you know when something exciting happens",
                        style: TextStyles.font12regular.copyWith(
                          color: ColorsManager.neutral_600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
