// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_conversation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartConversationResponse _$StartConversationResponseFromJson(
  Map<String, dynamic> json,
) => StartConversationResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : Conversation.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StartConversationResponseToJson(
  StartConversationResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
