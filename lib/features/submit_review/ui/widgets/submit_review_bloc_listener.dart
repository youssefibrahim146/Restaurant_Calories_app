import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/review/logic/reviews_cubit.dart';
import 'package:restaurant_calorie/features/submit_review/logic/submit_review_cubit.dart';
import 'package:restaurant_calorie/features/submit_review/logic/submit_review_state.dart';

class SubmitReviewBlocListener extends StatelessWidget {
  const SubmitReviewBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SubmitReviewCubit, SubmitReviewState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        if (state is Error) debugPrint(state.message);
        state.whenOrNull(
          loading: () => context.showLoadingDialog(),
          success: (message) {
            context.read<ReviewsCubit>().addReview(message);
            context.pop();
            context.showAppDialog(
              icon: AppAssets.done,
              title: AppStrings.reviewSubmittedSuccessfully,
              message: AppStrings.thankYouForYourReview,
              onConfirmTap: () {
                context.pop();
                context.pop();
                context.pop();
              },
            );
          },
          error: (message) {
            context.pop();
            context.showCustomDialog(
              title: AppStrings.error,
              message: message,
              dialogType: DialogType.error,
              btnOkText: AppStrings.gotIt,
            );
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
