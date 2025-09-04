import 'package:flutter/material.dart';

import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/features/review/ui/widgets/header_review.dart';
import 'package:restaurant_calorie/features/review/ui/widgets/review_center_widget.dart';
import 'package:restaurant_calorie/features/review/ui/widgets/text_review_widget.dart';

class ReviewSubmitScreen extends StatelessWidget {
  const ReviewSubmitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.main_300,
      body: Column(
        children: [
          50.margin,

          HeaderReview(),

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

                  ReviewCenterWidget(),
                  15.margin,
                  TextReviewWidget(),

                  Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      buttonText: AppStrings.submitreview,
                      backgroundColor: Color(0xFF285328),
                      onPressed: () {},
                    ),
                  ),
                  20.margin,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
