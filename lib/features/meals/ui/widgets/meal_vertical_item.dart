import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import '../../../../core/helpers/constants.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../mock_data/meal.dart';

class MealVerticalItem extends StatelessWidget {
  final Meal meal;

  const MealVerticalItem({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(Routes.mealDetailsScreen, arguments: meal),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            height: 90,
            padding: EdgeInsets.all(4),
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
                        meal.imageUrl,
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
                6.margin,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              meal.name,
                              style: TextStyles.font14Medium.copyWith(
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
                            radius: 12,
                            backgroundImage: AssetImage(
                              meal.restaurant.imageUrl,
                            ),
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
                      8.margin,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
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
                          SvgPicture.asset(AppStrings.send),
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
