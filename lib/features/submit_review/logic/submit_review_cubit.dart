import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/review/repo/reviews_repo.dart';
import 'package:restaurant_calorie/features/submit_review/data/models/submit_review_request.dart';

import 'submit_review_state.dart';

// TODO: ADD THE SUBMITTED REVIEW TO THE REVIEW LIST
class SubmitReviewCubit extends Cubit<SubmitReviewState> {
  final ReviewsRepo _repo;

  SubmitReviewCubit(this._repo) : super(SubmitReviewState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController submitReviewController = TextEditingController();

  void _submitReview(String restaurantId, int rating) async {
    emit(SubmitReviewState.loading());
    final result = await _repo.submitReview(
      SubmitReviewRequest(
        restaurantId: restaurantId,
        rating: rating,
        comment: submitReviewController.text.trim(),
      ),
    );
    result.when(
      success: (data) => emit(SubmitReviewState.success(data.review!)),
      failure: (error) => emit(SubmitReviewState.error(error.message!)),
    );
  }

  void validateThenSubmitReview({required String restaurantId, required int rating}) {
    if (formKey.currentState!.validate()) {
      _submitReview(restaurantId, rating);
    }
  }

  @override
  Future<void> close() async {
    formKey.currentState?.dispose();
    submitReviewController.dispose();
    await super.close();
  }
}
