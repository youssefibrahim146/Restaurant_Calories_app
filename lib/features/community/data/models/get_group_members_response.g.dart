// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_group_members_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGroupMembersResponse _$GetGroupMembersResponseFromJson(
  Map<String, dynamic> json,
) => GetGroupMembersResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  members: (json['data'] as List<dynamic>)
      .map((e) => GroupMember.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetGroupMembersResponseToJson(
  GetGroupMembersResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.members,
};

GroupMember _$GroupMemberFromJson(Map<String, dynamic> json) => GroupMember(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  userId: json['userId'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GroupMemberToJson(GroupMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'userId': instance.userId,
      'user': instance.user,
    };
