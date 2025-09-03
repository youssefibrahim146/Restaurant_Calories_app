import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/styles.dart';
import '../../../../mock_data/meal_ingredients.dart';

class IngredientWidget extends StatelessWidget {
  final MealIngredients ingredients;

  const IngredientWidget({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ingredients.ingredient,
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
        8.margin,
        Text(
          '🧀 Fat: ${ingredients.fat}g',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
        4.margin,
        Text(
          '🍗 Protein: ${ingredients.protein}g',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
        4.margin,
        Text(
          '🌾 Carbs: ${ingredients.carbs}g',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
        4.margin,
        Text(
          '🥦 Veggies: ${ingredients.veggiesPercentage}%',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
      ],
    );
  }
}
