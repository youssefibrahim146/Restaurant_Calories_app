// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_profile_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProfileRequestBody _$CreateProfileRequestBodyFromJson(
  Map<String, dynamic> json,
) => CreateProfileRequestBody(
  username: json['username'] as String,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$CreateProfileRequestBodyToJson(
  CreateProfileRequestBody instance,
) => <String, dynamic>{
  'username': instance.username,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'bio': instance.bio,
};
