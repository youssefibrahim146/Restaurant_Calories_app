import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/review_item.dart';

class ReviewsSection extends StatelessWidget {
  // TODO: add reviews list
  final bool shrinkWrap;

  const ReviewsSection({super.key, this.shrinkWrap = true});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: shrinkWrap ? null : EdgeInsets.all(16),
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: shrinkWrap ? 5 : 10,
      itemBuilder: (context, index) => ReviewItem(
        userName: "Manar Rabie",
        userImage: "assets/images/user.png",
        reviewText:
            "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
        rating: 4,
      ),
      separatorBuilder: (context, index) => 6.margin,
    );
  }
}
