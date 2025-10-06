import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';
import 'package:restaurant_calorie/core/widgets/review_item.dart';

class ReviewsSection extends StatelessWidget {
  final List<Review> reviews;
  final bool shrinkWrap;

  const ReviewsSection({super.key, required this.reviews, this.shrinkWrap = true});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: shrinkWrap ? null : EdgeInsetsDirectional.all(16),
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: reviews.length,
      itemBuilder: (context, index) =>
          ReviewItem(userName: "Manar Rabie", reviewText: reviews[index].comment, rating: reviews[index].rating),
      separatorBuilder: (context, index) => 6.margin,
    );
  }
}
