// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_story_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateStoryRequest _$CreateStoryRequestFromJson(Map<String, dynamic> json) =>
    CreateStoryRequest(
      content: json['content'] as String,
      imageUrl: json['imageUrl'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$CreateStoryRequestToJson(CreateStoryRequest instance) =>
    <String, dynamic>{
      'content': instance.content,
      'imageUrl': instance.imageUrl,
      'expiresAt': instance.expiresAt.toIso8601String(),
    };
