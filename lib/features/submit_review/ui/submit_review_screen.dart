import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/submit_review/logic/submit_review_cubit.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/app_button.dart';
import 'widgets/star_rating.dart';
import 'widgets/submit_review_bloc_listener.dart';

class SubmitReviewScreen extends StatefulWidget {
  final String restaurantId;

  const SubmitReviewScreen({super.key, required this.restaurantId});

  @override
  State<SubmitReviewScreen> createState() => _SubmitReviewScreenState();
}

class _SubmitReviewScreenState extends State<SubmitReviewScreen> {
  int rating = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9ED79E),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: ColorsManager.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: SvgPicture.asset(
                                      AppStrings.arrowLeft,
                                      colorFilter: ColorFilter.mode(
                                        const Color(0xFFF4FAF3),
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                ),
                                Text(
                                  'Review',
                                  style: TextStyles.font20SemiBold.copyWith(
                                    color: ColorsManager.primary,
                                  ),
                                ),
                                SvgPicture.asset(AppStrings.magicPen),
                              ],
                            ),
                            12.margin,
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE4F5E3),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '👀Share the flavor!',
                                    style: TextStyles.font16Medium.copyWith(
                                      color: ColorsManager.primary,
                                    ),
                                  ),
                                  4.margin,
                                  Text(
                                    'Let others know what you think — your review makes a difference!',
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      24.margin,
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFBFBFB),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(30),
                              topLeft: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            children: [
                              24.margin,
                              Text(
                                'Enjoyed your meal?',
                                style: TextStyles.font18SemiBold.copyWith(
                                  color: const Color(0xFF252725),
                                ),
                              ),
                              16.margin,
                              StarRating(onRatingChanged: (value) => rating = value),
                              60.margin,
                              Text(
                                'Write your review',
                                style: TextStyles.font18SemiBold.copyWith(
                                  color: const Color(0xFF252725),
                                ),
                              ),
                              16.margin,
                              Form(
                                key: context.read<SubmitReviewCubit>().formKey,
                                child: TextFormField(
                                  controller: context
                                      .read<SubmitReviewCubit>()
                                      .submitReviewController,
                                  maxLines: 5,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(color: Color(0xFFE7E7E6)),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(color: Color(0xFFE7E7E6)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(color: Color(0xFFE7E7E6)),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter a review';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              Spacer(),
                              AppButton(
                                buttonText: 'Submit review',
                                onPressed: () async {
                                  context.read<SubmitReviewCubit>().validateThenSubmitReview(
                                    restaurantId: widget.restaurantId,
                                    rating: rating,
                                  );
                                },
                                buttonWidth: MediaQuery.of(context).size.width,
                              ),
                              20.margin,
                            ],
                          ),
                        ),
                      ),
                      SubmitReviewBlocListener(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
