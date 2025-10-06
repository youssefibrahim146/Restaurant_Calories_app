import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';

import '../../../core/widgets/common_app_bar.dart';

class LastMatchedMealScreen extends StatelessWidget {
  const LastMatchedMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.lastMatchedMeal,
        actionIcon: SvgPicture.asset(AppAssets.bowlSteamFilled, width: 24, height: 24, matchTextDirection: true,),
      ),
      body: ListView.separated(
        padding: const EdgeInsetsDirectional.all(16),
        itemBuilder: (context, index) {
          return MealVerticalItem(meal: <Meal>[][index], restaurant: <Meal>[][index].restaurant!,);
        },
        separatorBuilder: (context, index) => 12.margin,
        itemCount: [].length,
      ),
    );
  }
}
