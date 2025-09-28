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
      : StartConversationResponseData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$StartConversationResponseToJson(
  StartConversationResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

StartConversationResponseData _$StartConversationResponseDataFromJson(
  Map<String, dynamic> json,
) => StartConversationResponseData(
  id: json['id'] as String,
  createdAt: json['createdAt'] as String,
  members: (json['members'] as List<dynamic>)
      .map((e) => Member.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StartConversationResponseDataToJson(
  StartConversationResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt,
  'members': instance.members,
};
