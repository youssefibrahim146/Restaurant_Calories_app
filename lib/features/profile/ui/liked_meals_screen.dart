import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';

import 'package:restaurant_calorie/mock_data/meal.dart';

class LikedMealsScreen extends StatelessWidget {
  const LikedMealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Meal> meals = fastFoodMeals;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.likedmeals2,
          style: TextStyles.font20SemiBold.copyWith(
            fontWeight: FontWeight.w600,
            color: const Color(0xFF101010),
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
              child: SvgPicture.asset(AppStrings.favorite),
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
