import 'package:freezed_annotation/freezed_annotation.dart';

import 'member.dart';

part 'start_conversation_response.g.dart';

@JsonSerializable()
class StartConversationResponse {
  final String status;
  final String message;
  final StartConversationResponseData? data;

  StartConversationResponse({required this.status, required this.message, required this.data});

  factory StartConversationResponse.fromJson(Map<String, dynamic> json) =>
      _$StartConversationResponseFromJson(json);
}

@JsonSerializable()
class StartConversationResponseData {
  final String id;
  final String createdAt;
  final List<Member> members;

  StartConversationResponseData({required this.id, required this.createdAt, required this.members});

  factory StartConversationResponseData.fromJson(Map<String, dynamic> json) =>
      _$StartConversationResponseDataFromJson(json);
}
