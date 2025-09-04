import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class NotificationWeekWidget extends StatelessWidget {
  const NotificationWeekWidget({
    super.key,
    required this.imageUrl,

    required this.message,
    required this.time,
  });
  final String imageUrl;

  final String message;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(AppStrings.ellipse, fit: BoxFit.cover),
              4.margin,
              CircleAvatar(radius: 24, backgroundImage: NetworkImage(imageUrl)),
              12.margin,
            ],
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyles.font12Medium.copyWith(
                    color: ColorsManager.neutral_500,
                  ),
                ),
                3.margin,
                Text(
                  time,
                  style: TextStyles.font12Medium.copyWith(
                    color: ColorsManager.neutral_500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
