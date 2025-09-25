import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_review_request.g.dart';

@JsonSerializable()
class SubmitReviewRequest {
  final String restaurantId;
  final int rating;
  final String comment;

  SubmitReviewRequest({required this.restaurantId, required this.rating, required this.comment});

  Map<String, dynamic> toJson() => _$SubmitReviewRequestToJson(this);
}
