// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Member _$MemberFromJson(Map<String, dynamic> json) => Member(
  id: json['id'] as String,
  conversationId: json['conversationId'] as String?,
  groupId: json['groupId'] as String?,
  userId: json['userId'] as String,
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MemberToJson(Member instance) => <String, dynamic>{
  'id': instance.id,
  'conversationId': instance.conversationId,
  'groupId': instance.groupId,
  'userId': instance.userId,
  'user': instance.user,
};
