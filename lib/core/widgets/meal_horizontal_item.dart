import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';

import '../../mock_data/meal.dart';
import '../helpers/constants.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';

class MealHorizontalItem extends StatelessWidget {
  final Meal meal;

  const MealHorizontalItem({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(Routes.mealDetailsScreen, arguments: meal),
      child: Container(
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
                    child: Image.asset(meal.imageUrl, fit: BoxFit.cover),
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
                        text: '${meal.price} ',
                        style: TextStyles.font16SemiBold.copyWith(
                          color: ColorsManager.primary,
                        ),
                        children: [
                          TextSpan(
                            text: AppStrings.currency,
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
                      Expanded(
                        child: Text(
                          meal.name,
                          style: TextStyles.font14SemiBold.copyWith(
                            color: const Color(0xFF252725),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SvgPicture.asset(
                        AppStrings.calories,
                        width: 16,
                        height: 16,
                      ),
                      2.margin,
                      Text(
                        '${meal.ingredients.calories} cal',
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
                        backgroundImage: AssetImage(meal.restaurant.imageUrl),
                      ),
                      4.margin,
                      Expanded(
                        child: Text(
                          meal.restaurant.name,
                          style: TextStyles.font12.copyWith(
                            color: const Color(0xFF6D6F6B),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${meal.kilometers}km away',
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
      ),
    );
  }
}
