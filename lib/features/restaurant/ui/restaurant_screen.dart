import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/home/data/models/meal.dart';
import 'package:restaurant_calorie/features/restaurant/ui/widgets/restaurant_details.dart';
import 'package:restaurant_calorie/features/restaurant/ui/widgets/restaurant_list.dart';
import 'package:restaurant_calorie/features/restaurant/ui/widgets/resturant_slider.dart';
import 'package:restaurant_calorie/features/restaurant/ui/widgets/review_section.dart';

class RestaurantScreen extends StatelessWidget {
  const RestaurantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.macDonalds,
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
            child: SvgPicture.asset(AppStrings.favorite),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ResturantSlider(),
            Padding(
              padding: EdgeInsets.only(top: 12, bottom: 12, left: 12, right: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  RestaurantDetails(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.macDonaldsMeals,
                        style: TextStyles.font18SemiBold,
                      ),
                      TextButton(
                        onPressed: () {},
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
                  RestaurantList(meals: meals),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.reviews,
                        style: TextStyles.font18SemiBold,
                      ),
                      TextButton(
                        onPressed: () {},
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
            ),
          ],
        ),
      ),
    );
  }
}
