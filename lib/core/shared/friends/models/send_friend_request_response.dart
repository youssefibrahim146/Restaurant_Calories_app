import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_friend_request_response.g.dart';

@JsonSerializable()
class SendFriendRequestResponse {
  final String status;
  final String message;
  final SendFriendRequestResponseData? data;

  SendFriendRequestResponse({required this.status, required this.message, required this.data});

  factory SendFriendRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$SendFriendRequestResponseFromJson(json);
}

@JsonSerializable()
class SendFriendRequestResponseData {
  final String id;
  final String requesterId;
  final String addresseeId;
  final String status;
  final String createdAt;

  SendFriendRequestResponseData({
    required this.id,
    required this.requesterId,
    required this.addresseeId,
    required this.status,
    required this.createdAt,
  });

  factory SendFriendRequestResponseData.fromJson(Map<String, dynamic> json) =>
      _$SendFriendRequestResponseDataFromJson(json);
}
