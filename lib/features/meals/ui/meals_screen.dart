import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/meals/ui/widgets/meal_vertical_item.dart';

import '../../../core/helpers/constants.dart';
import '../../../mock_data/meal.dart';
import '../../../mock_data/restaurant.dart';

class MealsScreen extends StatelessWidget {
  final (List<Meal>, String, RestaurantType?) meals;

  const MealsScreen({super.key, required this.meals});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: meals.$2,
        actionIcon: meals.$3 != null
            ? SvgPicture.asset(
                meals.$3 == RestaurantType.luxury ||
                        meals.$3 == RestaurantType.fastFood
                    ? AppStrings.hamburger
                    : AppStrings.coffee,
              )
            : null,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return MealVerticalItem(meal: meals.$1[index]);
        },
        separatorBuilder: (context, index) => 12.margin,
        itemCount: meals.$1.length,
      ),
    );
  }
}
