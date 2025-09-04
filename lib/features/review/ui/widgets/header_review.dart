import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class HeaderReview extends StatelessWidget {
  const HeaderReview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: SvgPicture.asset(
                  AppStrings.arrowLeft,
                  color: ColorsManager.main_600,
                ),
              ),
            ),
            const Spacer(),
            Text(
              AppStrings.reviews,
              style: TextStyles.font20SemiBold.copyWith(
                color: ColorsManager.main_600,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: SvgPicture.asset(AppStrings.review),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorsManager.main_100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "👀 Share the flavor!",
                  style: TextStyles.font16Medium.copyWith(
                    color: ColorsManager.main_700,
                  ),
                ),
                6.margin,
                Text(
                  "Let others know what you think — your review makes a difference!",
                  style: TextStyles.font12regular.copyWith(
                    color: ColorsManager.neutral_600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
