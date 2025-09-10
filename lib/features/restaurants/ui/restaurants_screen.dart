import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../core/widgets/restaurant_item.dart';
import '../../../mock_data/restaurant.dart';

class RestaurantsScreen extends StatelessWidget {
  final RestaurantType type;

  const RestaurantsScreen({super.key, required this.type});

  String get title {
    switch (type) {
      case RestaurantType.coffee:
        return "Coffee Shops";
      case RestaurantType.fastFood:
        return "Fast Food";
      case RestaurantType.luxury:
        return "Luxury";
    }
  }

  List<Restaurant> get restaurants {
    switch (type) {
      case RestaurantType.coffee:
        return coffeeShops;
      case RestaurantType.fastFood:
        return fastFood;
      case RestaurantType.luxury:
        return luxury;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: title,
        actionIcon: SvgPicture.asset(
          title == 'Luxury'
              ? AppStrings.forkKnife
              : title == 'Fast Food'
              ? AppStrings.hamburger
              : AppStrings.coffee,
          colorFilter: ColorFilter.mode(const Color(0xFF234424), BlendMode.srcIn),
          width: 24,
          height: 24,
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          return RestaurantItem(restaurant: restaurants[index]);
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
