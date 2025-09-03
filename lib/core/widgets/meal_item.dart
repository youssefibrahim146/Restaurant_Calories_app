import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../helpers/constants.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';

class MealItem extends StatelessWidget {
  final String image;
  final int price;
  final String name;
  final int calories;
  final String restaurantName;
  final double kilometers;

  const MealItem({
    super.key,
    required this.image,
    required this.price,
    required this.name,
    required this.calories,
    required this.restaurantName,
    required this.kilometers,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  topLeft: Radius.circular(8),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 120,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: RichText(
                    text: TextSpan(
                      text: '$price ',
                      style: TextStyles.font16SemiBold.copyWith(
                        color: ColorsManager.primary,
                      ),
                      children: [
                        TextSpan(
                          text: 'EGP',
                          style: TextStyles.font12.copyWith(
                            color: const Color(0xFF6D6F6B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: TextStyles.font14SemiBold.copyWith(
                        color: const Color(0xFF252725),
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(
                      AppStrings.calories,
                      width: 16,
                      height: 16,
                    ),
                    2.margin,
                    Text(
                      '$calories cal',
                      style: TextStyles.font12Medium.copyWith(
                        color: const Color(0xFF6D6F6B),
                      ),
                    ),
                  ],
                ),
                4.margin,
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundImage: AssetImage(
                        'assets/images/restaurant.jpg',
                      ),
                    ),
                    4.margin,
                    Text(
                      restaurantName,
                      style: TextStyles.font12.copyWith(
                        color: const Color(0xFF6D6F6B),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${kilometers}km away',
                      style: TextStyles.font12.copyWith(
                        color: const Color(0xFFAFB2AE),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
