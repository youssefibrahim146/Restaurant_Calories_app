import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'send_message_response.g.dart';

@JsonSerializable()
class SendMessageResponse {
  final String status;
  final String message;
  final SendMessageResponseData? data;

  SendMessageResponse({required this.status, required this.message, required this.data});

  factory SendMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseFromJson(json);
}

@JsonSerializable()
class SendMessageResponseData {
  final String id;
  final String createdAt;
  final String content;
  final String? conversationId;
  final String? groupId;
  final String senderId;
  final User? sender;

  SendMessageResponseData({
    required this.id,
    required this.createdAt,
    required this.content,
    this.conversationId,
    this.groupId,
    required this.senderId,
    this.sender,
  });

  factory SendMessageResponseData.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseDataFromJson(json);
}
