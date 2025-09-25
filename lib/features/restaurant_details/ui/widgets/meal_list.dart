import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

import '../../../../core/widgets/meal_horizontal_item.dart';

class MealList extends StatelessWidget {
  final List<Meal> meals;
  final Restaurant restaurant;

  const MealList({super.key, required this.meals, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return MealHorizontalItem(meal: meals[index], restaurant: restaurant);
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
