import 'package:freezed_annotation/freezed_annotation.dart';

part 'start_conversation_request.g.dart';

@JsonSerializable()
class StartConversationRequest {
  final String friendId;

  StartConversationRequest({required this.friendId});

  Map<String, dynamic> toJson() => _$StartConversationRequestToJson(this);
}