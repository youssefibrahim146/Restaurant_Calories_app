// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_story_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateStoryResponse _$CreateStoryResponseFromJson(Map<String, dynamic> json) =>
    CreateStoryResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: CreateStoryResponseData.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CreateStoryResponseToJson(
  CreateStoryResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

CreateStoryResponseData _$CreateStoryResponseDataFromJson(
  Map<String, dynamic> json,
) => CreateStoryResponseData(
  id: json['id'] as String,
  content: json['content'] as String,
  imageUrl: json['imageUrl'] as String,
  createdAt: json['createdAt'] as String,
  expiresAt: json['expiresAt'] as String?,
  userId: json['userId'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateStoryResponseDataToJson(
  CreateStoryResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'content': instance.content,
  'imageUrl': instance.imageUrl,
  'createdAt': instance.createdAt,
  'expiresAt': instance.expiresAt,
  'userId': instance.userId,
  'user': instance.user,
};
