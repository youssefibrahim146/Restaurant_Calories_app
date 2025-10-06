// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stories_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoriesResponse _$StoriesResponseFromJson(Map<String, dynamic> json) =>
    StoriesResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      userStories: (json['data'] as List<dynamic>?)
          ?.map((e) => UserStories.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoriesResponseToJson(StoriesResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.userStories,
    };

UserStories _$UserStoriesFromJson(Map<String, dynamic> json) => UserStories(
  id: json['id'] as String,
  fullName: json['fullName'] as String,
  stories: (json['stories'] as List<dynamic>)
      .map((e) => Story.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserStoriesToJson(UserStories instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'stories': instance.stories,
    };

Story _$StoryFromJson(Map<String, dynamic> json) => Story(
  id: json['id'] as String,
  content: json['content'] as String,
  imageUrl: json['imageUrl'] as String?,
  createdAt: json['createdAt'] as String,
  expiresAt: json['expiresAt'] as String?,
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoryToJson(Story instance) => <String, dynamic>{
  'id': instance.id,
  'content': instance.content,
  'imageUrl': instance.imageUrl,
  'createdAt': instance.createdAt,
  'expiresAt': instance.expiresAt,
  'user': instance.user,
};
