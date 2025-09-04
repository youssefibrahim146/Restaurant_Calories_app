import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';

class ReviewSubmitScreen extends StatelessWidget {
  const ReviewSubmitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.main_300,
      body: Column(
        children: [
          50.margin,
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

          20.margin,

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xffF5F5F5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.margin,

                  Center(
                    child: Text(
                      "Enjoyed your meal?",
                      style: TextStyles.font18SemiBold.copyWith(
                        color: ColorsManager.neutral_950,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => Icon(
                        index < 3 ? Icons.star : Icons.star_border,
                        color: ColorsManager.secondaryyellow,
                        size: 32,
                      ),
                    ),
                  ),

                  50.margin,

                  Center(
                    child: Text(
                      "Write your review",
                      style: TextStyles.font18SemiBold.copyWith(
                        color: ColorsManager.neutral_950,
                      ),
                    ),
                  ),
                  12.margin,
                  TextField(
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText:
                          "Tried the McDonald's cheeseburger again and honestly — it hits every time. Soft bun, juicy patty, just the right amount of cheese and pickles. It’s not gourmet, but for the price and speed, it's a solid bite |",
                      hintStyle: TextStyles.font12regular.copyWith(
                        color: Color(0xFF454644),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE7E7E6)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE7E7E6)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      buttonText: AppStrings.submitreview,
                      backgroundColor: Color(0xFF285328),
                      onPressed: () {},
                    ),
                  ),
                  16.margin,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
