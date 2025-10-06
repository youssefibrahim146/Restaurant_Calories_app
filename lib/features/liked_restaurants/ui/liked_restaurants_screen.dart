import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

import 'package:restaurant_calorie/core/widgets/restaurant_item.dart';

import '../../../core/widgets/common_app_bar.dart';

class LikedRestaurantsScreen extends StatelessWidget {
  const LikedRestaurantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.likedRestaurants,
        actionIcon: SvgPicture.asset(
          AppAssets.forkKnifeFilled,
          width: 24,
          height: 24, matchTextDirection: true,
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsetsDirectional.all(16),
        itemCount: [].length,
        itemBuilder: (context, index) {
          return RestaurantItem(restaurant: <Restaurant>[][index]);
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
