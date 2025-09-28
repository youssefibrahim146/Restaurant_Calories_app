// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respond_to_friend_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RespondToFriendRequestBody _$RespondToFriendRequestBodyFromJson(
  Map<String, dynamic> json,
) => RespondToFriendRequestBody(
  requestId: json['requestId'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$RespondToFriendRequestBodyToJson(
  RespondToFriendRequestBody instance,
) => <String, dynamic>{
  'requestId': instance.requestId,
  'status': instance.status,
};
