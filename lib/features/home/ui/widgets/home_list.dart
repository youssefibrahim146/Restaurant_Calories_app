import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/widgets/meal_item.dart';
import '../../data/models/meal.dart';

class HomeList extends StatelessWidget {
  final List<Meal> meals;

  const HomeList({super.key, required this.meals});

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
            image: meal.image,
            price: meal.price,
            name: meal.name,
            calories: meal.calories,
            restaurantName: meal.restaurantName,
            kilometers: meal.kilometers,
          );
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
