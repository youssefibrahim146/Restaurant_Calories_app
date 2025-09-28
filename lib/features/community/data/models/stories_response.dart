import 'package:freezed_annotation/freezed_annotation.dart';

part 'stories_response.g.dart';

@JsonSerializable()
class StoriesResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<UserStories>? userStories;

  StoriesResponse({required this.status, required this.message, required this.userStories});

  factory StoriesResponse.fromJson(Map<String, dynamic> json) => _$StoriesResponseFromJson(json);
}

@JsonSerializable()
class UserStories {
  final String id;
  final String fullName;
  final List<Story> stories;

  UserStories({required this.id, required this.fullName, required this.stories});

  factory UserStories.fromJson(Map<String, dynamic> json) => _$UserStoriesFromJson(json);
}

@JsonSerializable()
class Story {
  final String id;
  final String content;
  final String imageUrl;
  final String createdAt;
  final String? expiresAt;

  Story({
    required this.id,
    required this.content,
    required this.imageUrl,
    required this.createdAt,
    required this.expiresAt,
  });

  factory Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);
}
