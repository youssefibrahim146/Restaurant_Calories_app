import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';

import 'package:restaurant_calorie/mock_data/meal.dart';

class LastMatchedMealScreen extends StatelessWidget {
  const LastMatchedMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Meal> meals = fastFoodMeals;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.lastMatchedMeal,
          style: TextStyles.font20SemiBold.copyWith(
            fontWeight: FontWeight.w600,
            color: Color(0xFF101010),
          ),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(AppStrings.arrowLeft),
          ),
        ),
        actions: [
          InkWell(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(AppStrings.coffemeals),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) {
            return MealVerticalItem(meal: meals[index]);
          },
          separatorBuilder: (context, index) => 12.margin,
          itemCount: meals.length,
        ),
      ),
    );
  }
}
