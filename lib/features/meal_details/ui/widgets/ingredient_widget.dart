import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/styles.dart';

class IngredientWidget extends StatelessWidget {
  final String? ingredient;
  final double? fat;
  final double? protein;
  final double? carbs;
  final double? veggiesPercentage;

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
        if (ingredient != null)
          Text(ingredient!, style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B))),
        if (ingredient != null) 8.margin,
        if (fat != null)
          Text(
            '🧀 ${AppStrings.fat}: $fat${AppStrings.g}',
            style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
          ),
        if (fat != null) 4.margin,
        if (protein != null)
          Text(
            '🍗 ${AppStrings.protein}: $protein${AppStrings.g}',
            style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
          ),
        if (protein != null) 4.margin,
        if (carbs != null)
          Text(
            '🌾 ${AppStrings.carbs}: $carbs${AppStrings.g}',
            style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
          ),
        if (carbs != null) 4.margin,
        if (veggiesPercentage != null)
          Text(
            '🥦 ${AppStrings.veggies}: $veggiesPercentage%',
            style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
          ),
      ],
    );
  }
}
