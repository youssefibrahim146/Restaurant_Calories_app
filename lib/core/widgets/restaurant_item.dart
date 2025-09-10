import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../../mock_data/restaurant.dart';

class RestaurantItem extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantItem({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.pushNamed(Routes.restaurantDetailsScreen, arguments: restaurant),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            height: 110,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Row(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.asset(
                        restaurant.imageUrl,
                        width: constraints.maxWidth * 0.3,
                        height: constraints.maxHeight,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.8),
                              blurRadius: 2,
                              offset: Offset(0, 0),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(4),
                        child: SvgPicture.asset(AppStrings.favorite),
                      ),
                    ),
                  ],
                ),
                8.margin,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              restaurant.name,
                              style: TextStyles.font14SemiBold.copyWith(
                                color: const Color(0xFF252725),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            restaurant.rating.toString(),
                            style: TextStyles.font14Bold.copyWith(
                              color: ColorsManager.primary,
                            ),
                          ),
                        ],
                      ),
                      4.margin,
                      Text(
                        restaurant.locationDetails,
                        style: TextStyles.font14.copyWith(
                          color: const Color(0xFF6D6F6B),
                        ),
                      ),
                      4.margin,
                      Row(
                        children: [
                          SvgPicture.asset(AppStrings.timer),
                          4.margin,
                          Text(
                            restaurant.time,
                            style: TextStyles.font12.copyWith(
                              color: const Color(0xFFAFB2AE),
                            ),
                          ),
                          const Spacer(),
                          SvgPicture.asset(AppStrings.mapPinGray),
                          4.margin,
                          Text(
                            restaurant.distance,
                            style: TextStyles.font12.copyWith(
                              color: const Color(0xFFAFB2AE),
                            ),
                          ),
                        ],
                      ),
                      4.margin,
                      Row(
                        children: [
                          ...List.generate(
                            5,
                            (index) => const Icon(
                              Icons.star,
                              size: 14,
                              color: Color(0xFFE5E100),
                            ),
                          ),
                          7.margin,
                          Expanded(
                            child: Text(
                              "(${restaurant.reviews} Reviews)",
                              style: TextStyles.font12.copyWith(
                                color: const Color(0xFFAFB2AE),
                              ),
                              overflow: TextOverflow.ellipsis,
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
        },
      ),
    );
  }
}
