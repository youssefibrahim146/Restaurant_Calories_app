import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';

part 'get_stories_by_user_response.g.dart';

@JsonSerializable()
class GetStoriesByUserResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<Story> stories;

  GetStoriesByUserResponse({required this.status, required this.message, required this.stories});

  factory GetStoriesByUserResponse.fromJson(Map<String, dynamic> json) =>
      _$GetStoriesByUserResponseFromJson(json);
}
