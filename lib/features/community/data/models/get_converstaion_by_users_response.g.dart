// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_converstaion_by_users_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetConversationByUsersResponse _$GetConversationByUsersResponseFromJson(
  Map<String, dynamic> json,
) => GetConversationByUsersResponse(
  status: json['status'] as String,
  conversation: json['data'] == null
      ? null
      : Conversation.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetConversationByUsersResponseToJson(
  GetConversationByUsersResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'data': instance.conversation,
};
