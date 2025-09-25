// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_review_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitReviewRequest _$SubmitReviewRequestFromJson(Map<String, dynamic> json) =>
    SubmitReviewRequest(
      restaurantId: json['restaurantId'] as String,
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String,
    );

Map<String, dynamic> _$SubmitReviewRequestToJson(
  SubmitReviewRequest instance,
) => <String, dynamic>{
  'restaurantId': instance.restaurantId,
  'rating': instance.rating,
  'comment': instance.comment,
};
