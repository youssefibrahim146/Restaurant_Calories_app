import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class ReviewCenterWidget extends StatelessWidget {
  const ReviewCenterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
      ],
    );
  }
}
