import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/font_weight_helper.dart';
import 'package:restaurant_calorie/features/meal_details/ui/widgets/information_widget.dart';
import 'package:restaurant_calorie/features/meal_details/ui/widgets/ingredient_widget.dart';
import 'package:restaurant_calorie/features/meal_details/ui/widgets/selectable_circles.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/theming/colors.dart';
import '../../../core/theming/styles.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../mock_data/meal.dart';

class MealDetailsScreen extends StatelessWidget {
  final Meal meal;

  const MealDetailsScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.mealDetails,
        actionIcon: SvgPicture.asset(AppStrings.favorite),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              meal.imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 150,
            ),
          ),
          12.margin,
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
              const Spacer(),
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
            ],
          ),
          8.margin,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                meal.name,
                style: TextStyles.font18SemiBold.copyWith(
                  color: const Color(0xFF252725),
                ),
              ),
              SvgPicture.asset(AppStrings.send, height: 30, width: 30),
            ],
          ),
          12.margin,
          Text(
            AppStrings.ingredients,
            style: TextStyles.font14Medium.copyWith(
              color: const Color(0xFF252725),
            ),
          ),
          8.margin,
          IngredientWidget(ingredients: meal.ingredients),
          24.margin,
          InformationWidget(
            duration: meal.duration,
            howMany: meal.howMany,
            calories: meal.ingredients.calories,
          ),
          16.margin,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose Size',
                    style: TextStyles.font16Medium.copyWith(
                      color: const Color(0xFF252725),
                    ),
                  ),
                  8.margin,
                  SelectableCircles(items: ['S', 'M', 'L']),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Single or Double?',
                    style: TextStyles.font16Medium.copyWith(
                      color: const Color(0xFF252725),
                    ),
                  ),
                  8.margin,
                  SelectableCircles(items: ['S', 'D']),
                ],
              ),
            ],
          ),
          24.margin,
          Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFCAE9C9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppStrings.calories),
                    4.margin,
                    Text(
                      'Total Calories',
                      style: TextStyles.font14.copyWith(
                        color: const Color(0xFF6D6F6B),
                      ),
                    ),
                  ],
                ),
                4.margin,
                RichText(
                  text: TextSpan(
                    text: '${1080} ',
                    style: TextStyles.font16SemiBold.copyWith(
                      color: ColorsManager.primary,
                    ),
                    children: [
                      TextSpan(
                        text: 'Kcal',
                        style: TextStyles.font14.copyWith(
                          color: const Color(0xFF6D6F6B),
                          fontWeight: FontWeightHelper.regular,
                        ),
                      ),
                    ],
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
