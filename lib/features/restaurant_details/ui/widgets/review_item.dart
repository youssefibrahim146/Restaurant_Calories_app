import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/styles.dart';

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
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(radius: 20, backgroundImage: AssetImage(userImage)),
              4.margin,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: TextStyles.font12.copyWith(color: Colors.black),
                    ),
                    4.margin,
                    Row(
                      children: List.generate(
                        5,
                        (index) => const Icon(
                          Icons.star,
                          size: 14,
                          color: Color(0xFFE5E100),
                        ),
                      ),
                    ),
                    4.margin,
                  ],
                ),
              ),
            ],
          ),
          6.margin,
          Text(
            reviewText,
            style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
          ),
        ],
      ),
    );
  }
}
