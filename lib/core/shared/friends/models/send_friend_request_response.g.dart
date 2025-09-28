// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_friend_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendFriendRequestResponse _$SendFriendRequestResponseFromJson(
  Map<String, dynamic> json,
) => SendFriendRequestResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : SendFriendRequestResponseData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendFriendRequestResponseToJson(
  SendFriendRequestResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

SendFriendRequestResponseData _$SendFriendRequestResponseDataFromJson(
  Map<String, dynamic> json,
) => SendFriendRequestResponseData(
  id: json['id'] as String,
  requesterId: json['requesterId'] as String,
  addresseeId: json['addresseeId'] as String,
  status: json['status'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$SendFriendRequestResponseDataToJson(
  SendFriendRequestResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'requesterId': instance.requesterId,
  'addresseeId': instance.addresseeId,
  'status': instance.status,
  'createdAt': instance.createdAt,
};
