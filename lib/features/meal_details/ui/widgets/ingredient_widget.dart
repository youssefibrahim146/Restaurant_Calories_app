import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/styles.dart';

class IngredientWidget extends StatelessWidget {
  final String ingredient;
  final double fat;
  final double protein;
  final double carbs;
  final double veggiesPercentage;

  const IngredientWidget({
    super.key,
    required this.ingredient,
    required this.fat,
    required this.protein,
    required this.carbs,
    required this.veggiesPercentage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ingredient, style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B))),
        8.margin,
        Text('🧀 Fat: ${fat}g', style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B))),
        4.margin,
        Text(
          '🍗 Protein: ${protein}g',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
        4.margin,
        Text(
          '🌾 Carbs: ${carbs}g',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
        4.margin,
        Text(
          '🥦 Veggies: $veggiesPercentage%',
          style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
        ),
      ],
    );
  }
}
