import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';

part 'reviews_response.g.dart';

@JsonSerializable()
class ReviewsResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<Review>? reviews;

  ReviewsResponse({required this.status, required this.message, required this.reviews});

  factory ReviewsResponse.fromJson(Map<String, dynamic> json) => _$ReviewsResponseFromJson(json);
}
