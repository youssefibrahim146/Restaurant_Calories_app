import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/review/logic/reviews_cubit.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/reviews/data/models/reviews_arguments.dart';
import 'package:restaurant_calorie/features/submit_review/logic/submit_review_cubit.dart';
import 'package:restaurant_calorie/features/submit_review/ui/submit_review_screen.dart';

import '../../../core/routing/routes.dart';
import '../../../core/widgets/review_section.dart';

class ReviewsScreen extends StatelessWidget {
  final String restaurantId;

  const ReviewsScreen({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.reviews,
        actionIcon: GestureDetector(
          onTap: () {
            // context.pushNamed(Routes.submitReviewsScreen, arguments: restaurantId);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: context.read<ReviewsCubit>()),
                    BlocProvider(create: (context) => getIt<SubmitReviewCubit>()),
                  ],
                  child: SubmitReviewScreen(restaurantId: restaurantId),
                ),
              ),
            );
          },
          child: SvgPicture.asset(AppAssets.magicPen, matchTextDirection: true,),
        ),
      ),
      body: BlocBuilder<ReviewsCubit, List<Review>>(
        builder: (context, reviews) {
          return ReviewsSection(shrinkWrap: false, reviews: reviews);
        },
      ),
    );
  }
}
