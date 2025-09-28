// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_review_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitReviewResponse _$SubmitReviewResponseFromJson(
  Map<String, dynamic> json,
) => SubmitReviewResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  review: json['data'] == null
      ? null
      : Review.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SubmitReviewResponseToJson(
  SubmitReviewResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.review,
};
