// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_conversations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetConversationsResponse _$GetConversationsResponseFromJson(
  Map<String, dynamic> json,
) => GetConversationsResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  conversations: (json['data'] as List<dynamic>?)
      ?.map((e) => Conversation.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetConversationsResponseToJson(
  GetConversationsResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.conversations,
};

Conversation _$ConversationFromJson(Map<String, dynamic> json) => Conversation(
  id: json['id'] as String,
  createdAt: json['createdAt'] as String,
  members: (json['members'] as List<dynamic>)
      .map((e) => Member.fromJson(e as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String?,
  messages: (json['messages'] as List<dynamic>?)
      ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ConversationToJson(Conversation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'members': instance.members,
      'name': instance.name,
      'messages': instance.messages,
    };
