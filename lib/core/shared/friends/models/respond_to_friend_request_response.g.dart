// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respond_to_friend_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RespondToFriendRequestResponse _$RespondToFriendRequestResponseFromJson(
  Map<String, dynamic> json,
) => RespondToFriendRequestResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : RespondToFriendRequestResponseData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$RespondToFriendRequestResponseToJson(
  RespondToFriendRequestResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

RespondToFriendRequestResponseData _$RespondToFriendRequestResponseDataFromJson(
  Map<String, dynamic> json,
) => RespondToFriendRequestResponseData(
  id: json['id'] as String,
  requesterId: json['requesterId'] as String,
  addresseeId: json['addresseeId'] as String,
  status: json['status'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$RespondToFriendRequestResponseDataToJson(
  RespondToFriendRequestResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'requesterId': instance.requesterId,
  'addresseeId': instance.addresseeId,
  'status': instance.status,
  'createdAt': instance.createdAt,
};
