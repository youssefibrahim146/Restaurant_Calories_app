import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/fast_food/data/model/restaurant.dart';
import 'package:restaurant_calorie/core/widgets/food_cart.dart';

class FastFoodScreen extends StatelessWidget {
  FastFoodScreen({super.key});
  final List<Restaurant> restaurants = [
    Restaurant(
      imageUrl: AppStrings.defultImage,
      name: "MacDonald's",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 40,
    ),
    Restaurant(
      imageUrl: AppStrings.defultImage,
      name: "Burger King",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 30,
    ),
    Restaurant(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
    Restaurant(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
    Restaurant(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
    Restaurant(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.fastFood2,
          style: TextStyles.font20SemiBold.copyWith(
            color: ColorsManager.secondaryblack,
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
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SvgPicture.asset(AppStrings.fast),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];
          return FoodCard(
            imageUrl: restaurant.imageUrl,
            name: restaurant.name,
            locationDetails: restaurant.locationDetails,
            time: restaurant.time,
            distance: restaurant.distance,
            rating: restaurant.rating,
            reviews: restaurant.reviews,
          );
        },
      ),
    );
  }
}
