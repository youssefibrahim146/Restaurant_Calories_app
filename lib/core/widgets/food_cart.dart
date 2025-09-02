import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class FoodCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String locationDetails;
  final String time;
  final String distance;
  final double rating;
  final int reviews;

  const FoodCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.locationDetails,
    required this.time,
    required this.distance,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imageUrl,
                    height: 100,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: SvgPicture.asset(AppStrings.favorite),
                  ),
                ),
              ],
            ),
            12.margin,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: TextStyles.font144SemiBold),
                      Text(rating.toString(), style: TextStyles.font144Bold),
                    ],
                  ),

                  4.margin,
                  Text(locationDetails, style: TextStyles.font144regular),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(AppStrings.timer),

                          3.margin,
                          Text(time, style: TextStyles.font12regular),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            SvgPicture.asset(AppStrings.location),
                            4.margin,
                            Text(distance, style: TextStyles.font12regular),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Row(
                        children: List.generate(
                          5,
                          (index) => const Icon(
                            Icons.star,
                            size: 14,
                            color: ColorsManager.secondaryyellow,
                          ),
                        ),
                      ),
                      7.margin,
                      Text(
                        "($reviews Reviews)",
                        style: TextStyles.font12regular,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
