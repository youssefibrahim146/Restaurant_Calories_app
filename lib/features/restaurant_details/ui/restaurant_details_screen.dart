import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/review_section.dart';
import 'package:restaurant_calorie/features/restaurant_details/ui/widgets/meal_list.dart';
import 'package:restaurant_calorie/features/restaurant_details/ui/widgets/restaurant_details.dart';

import '../../../core/routing/routes.dart';
import '../../../mock_data/restaurant.dart';

class RestaurantDetailsScreen extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantDetailsScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: restaurant.name,
        actionIcon: SvgPicture.asset(AppStrings.favorite),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              restaurant.imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 150,
            ),
          ),
          12.margin,
          RestaurantDetails(
            locationDetails: restaurant.locationDetails,
            restaurantName: restaurant.name,
            reviewsCount: restaurant.reviews,
            time: restaurant.time,
            distance: restaurant.distance,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                restaurant.type == RestaurantType.coffee
                    ? '${restaurant.name}’s Drinks'
                    : '${restaurant.name}’s Meals',
                style: TextStyles.font18SemiBold.copyWith(
                  color: const Color(0xFF252725),
                ),
              ),
              TextButton(
                onPressed: () {
                  context.pushNamed(
                    Routes.mealsScreen,
                    arguments: (restaurant.meals, restaurant.name, restaurant.type),
                  );
                },
                child: Text(
                  AppStrings.seeAll,
                  style: TextStyles.font12.copyWith(
                    color: const Color(0xFF6D6F6B),
                  ),
                ),
              ),
            ],
          ),
          4.margin,
          MealList(meals: restaurant.meals.take(5).toList()),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.reviews,
                style: TextStyles.font18SemiBold.copyWith(
                  color: const Color(0xFF252725),
                ),
              ),
              TextButton(
                onPressed: () => context.pushNamed(Routes.reviewsScreen),
                child: Text(
                  AppStrings.seeAll,
                  style: TextStyles.font12.copyWith(
                    color: const Color(0xFF6D6F6B),
                  ),
                ),
              ),
            ],
          ),
          ReviewsSection(),
        ],
      ),
    );
  }
}
