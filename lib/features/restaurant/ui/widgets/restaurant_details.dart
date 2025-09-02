import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class RestaurantDetails extends StatelessWidget {
  const RestaurantDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(AppStrings.location2),
            3.margin,
            Text(
              'location details',
              style: TextStyles.font144regular.copyWith(fontSize: 12),
            ),
          ],
        ),
        4.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'MacDonald s',
              style: TextStyles.font144SemiBold.copyWith(fontSize: 18),
            ),
            SvgPicture.asset(AppStrings.send2),
          ],
        ),
        Row(
          children: [
            Row(
              children: List.generate(
                5,
                (index) => const Icon(
                  Icons.star,
                  size: 14,
                  color: ColorsManager.secondaryyellow,
                ),
              ),
            ),
            7.margin,
            Text("('40' Reviews)", style: TextStyles.font12regular),
          ],
        ),

        Row(
          children: [
            Row(
              children: [
                SvgPicture.asset(AppStrings.timer),

                3.margin,
                Text('00h:35m:40s', style: TextStyles.font12regular),
              ],
            ),
            const SizedBox(width: 50),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  SvgPicture.asset(AppStrings.location),
                  4.margin,
                  Text('1.5 Km away', style: TextStyles.font12regular),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
