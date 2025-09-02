import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/home/data/models/meal.dart';

import '../../../../core/theming/colors.dart';

class RestaurantList extends StatelessWidget {
  final List<Meal> meals;

  const RestaurantList({super.key, required this.meals});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                        topLeft: Radius.circular(8),
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: 120,
                        child: Image.asset(
                          meals[index].image,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: RichText(
                          text: TextSpan(
                            text: '${meals[index].price} ',
                            style: TextStyles.font16SemiBold.copyWith(
                              color: ColorsManager.maincolors,
                            ),
                            children: [
                              TextSpan(
                                text: 'EGP',
                                style: TextStyles.font12.copyWith(
                                  color: const Color(0xFF6D6F6B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            meals[index].name,
                            style: TextStyles.font14SemiBold.copyWith(
                              color: const Color(0xFF252725),
                            ),
                          ),
                          const Spacer(),
                          SvgPicture.asset(
                            AppStrings.calories,
                            width: 16,
                            height: 16,
                          ),
                          2.margin,
                          Text(
                            '${meals[index].calories} cal',
                            style: TextStyles.font12Medium.copyWith(
                              color: const Color(0xFF6D6F6B),
                            ),
                          ),
                        ],
                      ),
                      4.margin,
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundImage: AssetImage(
                              'assets/images/restaurant.jpg',
                            ),
                          ),
                          4.margin,
                          Text(
                            meals[index].restaurantName,
                            style: TextStyles.font12.copyWith(
                              color: const Color(0xFF6D6F6B),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${meals[index].kilometers}km away',
                            style: TextStyles.font12.copyWith(
                              color: const Color(0xFFAFB2AE),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
