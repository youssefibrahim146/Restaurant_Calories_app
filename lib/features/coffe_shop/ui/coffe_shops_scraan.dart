import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/coffe_shop/data/model/coffe_model.dart';

import 'package:restaurant_calorie/core/widgets/food_cart.dart';

class CoffeShopsScraan extends StatelessWidget {
  CoffeShopsScraan({super.key});
  final List<CoffeModel> coffe = [
    CoffeModel(
      imageUrl: AppStrings.defultImage,
      name: "MacDonald's",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 40,
    ),
    CoffeModel(
      imageUrl: AppStrings.defultImage,
      name: "Burger King",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 30,
    ),
    CoffeModel(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
    CoffeModel(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
    CoffeModel(
      imageUrl: AppStrings.defultImage,
      name: "Hardee’s",
      locationDetails: "Location details",
      time: "00h:35m:40s",
      distance: "1.5 Km away",
      rating: 4.2,
      reviews: 25,
    ),
    CoffeModel(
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
          AppStrings.coffeShops,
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
            child: SvgPicture.asset(AppStrings.coffe),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: coffe.length,
        itemBuilder: (context, index) {
          final restaurant = coffe[index];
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
