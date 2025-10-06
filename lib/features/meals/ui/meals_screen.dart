import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_type.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';
import 'package:restaurant_calorie/features/meals/data/models/meals_arguments.dart';

import '../../../core/helpers/constants.dart';

class MealsScreen extends StatelessWidget {
  final MealsArguments mealsArguments;

  const MealsScreen({super.key, required this.mealsArguments});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: mealsArguments.title,
        actionIcon: mealsArguments.type != null
            ? SvgPicture.asset(
                mealsArguments.type == RestaurantType.luxury ||
                        mealsArguments.type == RestaurantType.fastFood
                    ? AppAssets.hamburger
                    : AppAssets.coffee, matchTextDirection: true,
              )
            : null,
      ),
      body: ListView.separated(
        padding: EdgeInsetsDirectional.all(16),
        itemBuilder: (context, index) => MealVerticalItem(
          meal: mealsArguments.meals[index],
          restaurant: mealsArguments.restaurant,
        ),
        separatorBuilder: (context, index) => 12.margin,
        itemCount: mealsArguments.meals.length,
      ),
    );
  }
}
