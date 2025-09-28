import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'create_story_response.g.dart';

@JsonSerializable()
class CreateStoryResponse {
  final String status;
  final String message;
  final CreateStoryResponseData data;

  CreateStoryResponse({required this.status, required this.message, required this.data});

  factory CreateStoryResponse.fromJson(Map<String, dynamic> json) => _$CreateStoryResponseFromJson(json);
}

@JsonSerializable()
class CreateStoryResponseData {
  final String id;
  final String content;
  final String imageUrl;
  final String createdAt;
  final String? expiresAt;
  final String userId;
  final User user;

  CreateStoryResponseData({
    required this.id,
    required this.content,
    required this.imageUrl,
    required this.createdAt,
    required this.expiresAt,
    required this.userId,
    required this.user,
  });

  factory CreateStoryResponseData.fromJson(Map<String, dynamic> json) =>
      _$CreateStoryResponseDataFromJson(json);
}
