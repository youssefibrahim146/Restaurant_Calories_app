import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';

import '../../../core/shared/meals/models/meal.dart';

class LikedMealsScreen extends StatelessWidget {
  const LikedMealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.likedMeals,
        actionIcon: SvgPicture.asset(AppStrings.favorite, width: 24, height: 24),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return MealVerticalItem(meal: <Meal>[][index], restaurant: <Meal>[][index].restaurant!,);
        },
        separatorBuilder: (context, index) => 12.margin,
        itemCount: [].length,
      ),
    );
  }
}
