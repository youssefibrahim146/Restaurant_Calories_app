// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMessageResponse _$SendMessageResponseFromJson(Map<String, dynamic> json) =>
    SendMessageResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : SendMessageResponseData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SendMessageResponseToJson(
  SendMessageResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

SendMessageResponseData _$SendMessageResponseDataFromJson(
  Map<String, dynamic> json,
) => SendMessageResponseData(
  id: json['id'] as String,
  createdAt: json['createdAt'] as String,
  content: json['content'] as String,
  conversationId: json['conversationId'] as String?,
  groupId: json['groupId'] as String?,
  senderId: json['senderId'] as String,
  sender: json['sender'] == null
      ? null
      : User.fromJson(json['sender'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SendMessageResponseDataToJson(
  SendMessageResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt,
  'content': instance.content,
  'conversationId': instance.conversationId,
  'groupId': instance.groupId,
  'senderId': instance.senderId,
  'sender': instance.sender,
};
