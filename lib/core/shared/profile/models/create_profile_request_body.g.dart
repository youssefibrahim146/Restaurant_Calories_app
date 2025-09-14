// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_profile_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProfileRequestBody _$CreateProfileRequestBodyFromJson(
  Map<String, dynamic> json,
) => CreateProfileRequestBody(
  username: json['username'] as String,
  location: json['location'] as String?,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$CreateProfileRequestBodyToJson(
  CreateProfileRequestBody instance,
) => <String, dynamic>{
  'username': instance.username,
  'location': instance.location,
  'bio': instance.bio,
};
