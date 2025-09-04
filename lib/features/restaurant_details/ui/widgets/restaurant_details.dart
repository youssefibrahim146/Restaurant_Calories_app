import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class RestaurantDetails extends StatelessWidget {
  final String locationDetails;
  final String restaurantName;
  final int reviewsCount;
  final String time;
  final String distance;

  const RestaurantDetails({
    super.key,
    required this.locationDetails,
    required this.restaurantName,
    required this.reviewsCount,
    required this.time,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(AppStrings.location),
            4.margin,
            Text(
              locationDetails,
              style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
            ),
          ],
        ),
        4.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              restaurantName,
              style: TextStyles.font18SemiBold.copyWith(
                color: const Color(0xFF0F2410),
              ),
            ),
            SvgPicture.asset(AppStrings.send),
          ],
        ),
        6.margin,
        Row(
          children: [
            ...List.generate(
              5,
              (index) =>
                  const Icon(Icons.star, size: 14, color: Color(0xFFE5E100)),
            ),
            7.margin,
            Text(
              "($reviewsCount Reviews)",
              style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
            ),
          ],
        ),
        2.margin,
        Row(
          children: [
            SvgPicture.asset(AppStrings.timer),
            4.margin,
            Text(
              time,
              style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
            ),
            40.margin,
            SvgPicture.asset(AppStrings.mapPinGray),
            4.margin,
            Text(
              distance,
              style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
            ),
          ],
        ),
      ],
    );
  }
}
