// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_stories_by_user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStoriesByUserResponse _$GetStoriesByUserResponseFromJson(
  Map<String, dynamic> json,
) => GetStoriesByUserResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  stories: (json['data'] as List<dynamic>)
      .map((e) => Story.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetStoriesByUserResponseToJson(
  GetStoriesByUserResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.stories,
};
