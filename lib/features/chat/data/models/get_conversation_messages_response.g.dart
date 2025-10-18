// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_conversation_messages_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetConversationMessagesResponse _$GetConversationMessagesResponseFromJson(
  Map<String, dynamic> json,
) => GetConversationMessagesResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  messages: (json['data'] as List<dynamic>?)
      ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetConversationMessagesResponseToJson(
  GetConversationMessagesResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.messages,
};

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  id: json['id'] as String,
  content: json['content'] as String,
  createdAt: json['createdAt'] as String,
  conversationId: json['conversationId'] as String?,
  groupId: json['groupId'] as String?,
  senderId: json['senderId'] as String,
  sender: Sender.fromJson(json['sender'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'id': instance.id,
  'content': instance.content,
  'createdAt': instance.createdAt,
  'conversationId': instance.conversationId,
  'groupId': instance.groupId,
  'senderId': instance.senderId,
  'sender': instance.sender,
};

Sender _$SenderFromJson(Map<String, dynamic> json) =>
    Sender(id: json['id'] as String, fullName: json['fullName'] as String);

Map<String, dynamic> _$SenderToJson(Sender instance) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
};
