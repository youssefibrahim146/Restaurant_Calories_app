import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

import 'member.dart';

part 'start_conversation_response.g.dart';

@JsonSerializable()
class StartConversationResponse {
  final String status;
  final String message;
  final Conversation? data;

  StartConversationResponse({required this.status, required this.message, required this.data});

  factory StartConversationResponse.fromJson(Map<String, dynamic> json) =>
      _$StartConversationResponseFromJson(json);
}
