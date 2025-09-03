import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/widgets/meal_item.dart';
import '../../../../mock_data/meal.dart';

class MealList extends StatelessWidget {
  final List<Meal> meals;

  const MealList({super.key, required this.meals});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];
          return MealItem(
            image: meal.imageUrl,
            price: meal.price,
            name: meal.name,
            calories: meal.ingredients.calories,
            restaurantName: meal.restaurant.name,
            kilometers: meal.kilometers,
          );
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
