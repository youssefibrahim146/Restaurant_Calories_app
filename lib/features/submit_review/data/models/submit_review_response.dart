import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';

part 'submit_review_response.g.dart';

@JsonSerializable()
class SubmitReviewResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final Review? review;

  SubmitReviewResponse({required this.status, required this.message, required this.review});

  factory SubmitReviewResponse.fromJson(Map<String, dynamic> json) =>
      _$SubmitReviewResponseFromJson(json);
}
