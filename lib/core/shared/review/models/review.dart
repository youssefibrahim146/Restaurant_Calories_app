import 'package:freezed_annotation/freezed_annotation.dart';

part 'review.g.dart';

@JsonSerializable()
class Review {
  final String id;
  final String userId;
  final String restaurantId;
  final int rating;
  final String comment;
  final String createdAt;

  Review({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}
