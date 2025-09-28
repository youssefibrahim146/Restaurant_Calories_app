import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_friend_request_body.g.dart';

@JsonSerializable()
class SendFriendRequestBody {
  final String addresseeId;

  SendFriendRequestBody({required this.addresseeId});

  Map<String, dynamic> toJson() => _$SendFriendRequestBodyToJson(this);
}
