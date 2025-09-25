import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

import '../../../../core/widgets/meal_horizontal_item.dart';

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
          return MealHorizontalItem(meal: meals[index], restaurant: meals[index].restaurant!,);
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
