import 'package:freezed_annotation/freezed_annotation.dart';

part 'respond_to_friend_request_body.g.dart';

@JsonSerializable()
class RespondToFriendRequestBody {
  final String requestId;
  final String status;

  RespondToFriendRequestBody({required this.requestId, required this.status});

  Map<String, dynamic> toJson() => _$RespondToFriendRequestBodyToJson(this);
}