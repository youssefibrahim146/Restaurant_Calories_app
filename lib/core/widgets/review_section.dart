import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class ReviewItem extends StatelessWidget {
  final String userName;
  final String userImage;
  final String reviewText;
  final int rating;

  const ReviewItem({
    super.key,
    required this.userName,
    required this.userImage,
    required this.reviewText,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(userImage),
                ),
                const SizedBox(width: 4),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                userName,
                                style: TextStyles.font12regular.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          3.margin,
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
                        ],
                      ),
                      4.margin,
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 8,
                right: 8,
                bottom: 2,
                top: 2,
              ),
              child: Text(reviewText, style: TextStyles.font10regular),
            ),
          ],
        ),
      ),
    );
  }
}

class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),

        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),
        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),
        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),
        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),
        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),
        ReviewItem(
          userName: "Manar Rabie",
          userImage: "assets/images/user.png",
          reviewText:
              "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
          rating: 4,
        ),
      ],
    );
  }
}
