import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'friends_response.g.dart';

@JsonSerializable()
class FriendsResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<FriendRequest>? friendRequests;

  FriendsResponse({required this.status, required this.message, required this.friendRequests});

  factory FriendsResponse.fromJson(Map<String, dynamic> json) => _$FriendsResponseFromJson(json);
}

@JsonSerializable()
class FriendRequest {
  final String id;
  final String requesterId;
  final String addresseeId;
  final String status;
  final String createdAt;
  final User requester;
  final User? addressee;

  FriendRequest({
    required this.id,
    required this.requesterId,
    required this.addresseeId,
    required this.status,
    required this.createdAt,
    required this.requester,
    this.addressee,
  });

  factory FriendRequest.fromJson(Map<String, dynamic> json) => _$FriendRequestFromJson(json);
}

extension FriendRequestMapper on FriendRequest {
  User getOtherUser(String myId) {
    return requesterId == myId ? addressee! : requester;
  }
}

