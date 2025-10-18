import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'get_group_members_response.g.dart';

@JsonSerializable()
class GetGroupMembersResponse {
  final String status;
  final String message;
  @JsonKey(name: "data")
  final List<GroupMember> members;

  GetGroupMembersResponse({required this.status, required this.message, required this.members});

  factory GetGroupMembersResponse.fromJson(Map<String, dynamic> json) => _$GetGroupMembersResponseFromJson(json);
}

@JsonSerializable()
class GroupMember {
  final String id;
  final String groupId;
  final String userId;
  final User user;

  GroupMember({required this.id, required this.groupId, required this.userId, required this.user});

  factory GroupMember.fromJson(Map<String, dynamic> json) => _$GroupMemberFromJson(json);
}