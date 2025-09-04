import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';

import '../../../core/routing/routes.dart';
import '../../../core/widgets/review_section.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.reviews,
        actionIcon: GestureDetector(
          onTap: () => context.pushNamed(Routes.submitReviewsScreen),
          child: SvgPicture.asset(AppStrings.magicPen),
        ),
      ),
      body: ReviewsSection(shrinkWrap: false),
    );
  }
}
