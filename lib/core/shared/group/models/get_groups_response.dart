import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/data/models/member.dart';

part 'get_groups_response.g.dart';

@JsonSerializable()
class GetGroupsResponse {
  final String status;
  final String message;
  @JsonKey(name: "data")
  final List<Conversation>? groups;

  GetGroupsResponse({required this.status, required this.message, this.groups});

  factory GetGroupsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetGroupsResponseFromJson(json);
}
