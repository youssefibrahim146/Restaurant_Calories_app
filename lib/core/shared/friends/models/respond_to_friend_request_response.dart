import 'package:freezed_annotation/freezed_annotation.dart';

part 'respond_to_friend_request_response.g.dart';

@JsonSerializable()
class RespondToFriendRequestResponse {
  final String status;
  final String message;
  final RespondToFriendRequestResponseData? data;

  RespondToFriendRequestResponse({required this.status, required this.message, this.data});

  factory RespondToFriendRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$RespondToFriendRequestResponseFromJson(json);
}

@JsonSerializable()
class RespondToFriendRequestResponseData {
  final String id;
  final String requesterId;
  final String addresseeId;
  final String status;
  final String createdAt;

  RespondToFriendRequestResponseData({
    required this.id,
    required this.requesterId,
    required this.addresseeId,
    required this.status,
    required this.createdAt,
  });

  factory RespondToFriendRequestResponseData.fromJson(Map<String, dynamic> json) =>
      _$RespondToFriendRequestResponseDataFromJson(json);
}
