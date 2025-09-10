import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/restaurant_item.dart';
import 'package:restaurant_calorie/mock_data/restaurant.dart';

import '../../../core/widgets/common_app_bar.dart';

class LikedRestaurantsScreen extends StatelessWidget {
  const LikedRestaurantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.likedRestaurants,
        actionIcon: SvgPicture.asset(AppStrings.forkKnifeFilled, width: 24, height: 24),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: fastFood.length,
        itemBuilder: (context, index) {
          return RestaurantItem(restaurant: fastFood[index]);
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
