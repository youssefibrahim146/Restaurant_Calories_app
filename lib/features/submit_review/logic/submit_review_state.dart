import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';

part 'submit_review_state.freezed.dart';

@freezed
class SubmitReviewState with _$SubmitReviewState {
  const factory SubmitReviewState.initial() = _Initial;
  const factory SubmitReviewState.loading() = Loading;
  const factory SubmitReviewState.success(Review review) = Success;
  const factory SubmitReviewState.error(String message) = Error;
}