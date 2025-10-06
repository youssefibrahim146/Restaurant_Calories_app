import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../theming/colors.dart';
import '../theming/styles.dart';

class ReviewItem extends StatelessWidget {
  final String userName;
  final String reviewText;
  final int rating;

  const ReviewItem({
    super.key,
    required this.userName,
    required this.reviewText,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.all(8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsetsDirectional.all(2),
                decoration: BoxDecoration(color: const Color(0xFFCAE9C9), shape: BoxShape.circle),
                child: Icon(Icons.person_outline, color: ColorsManager.primary),
              ),
              4.margin,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userName, style: TextStyles.font12.copyWith(color: Colors.black)),
                    4.margin,
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          Icons.star,
                          size: 14,
                          color: index < rating.toInt()
                              ? const Color(0xFFE5E100)
                              : const Color(0xFFD0D2CF),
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
          Text(reviewText, style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B))),
        ],
      ),
    );
  }
}
