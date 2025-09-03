import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/restaurant/ui/widgets/review_item.dart';

class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10,
      itemBuilder: (context, index) => ReviewItem(
        userName: "Manar Rabie",
        userImage: "assets/images/user.png",
        reviewText:
            "Lorem ipsum dolor sit amet consectetur. Potenti integer pellentesque nisl ac. Fermentum commodo d commodo accumsan metus cras porta.",
        rating: 4,
      ),separatorBuilder: (context, index) => 6.margin,
    );
  }
}
