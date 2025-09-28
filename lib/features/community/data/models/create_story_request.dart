import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_story_request.g.dart';

@JsonSerializable()
class CreateStoryRequest {
  final String content;
  final String imageUrl;
  final DateTime expiresAt;

  const CreateStoryRequest({
    required this.content,
    required this.imageUrl,
    required this.expiresAt,
  });

  Map<String, dynamic> toJson() => _$CreateStoryRequestToJson(this);
}
