import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_conversation_messages_response.g.dart';

@JsonSerializable()
class GetConversationMessagesResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<Message>? messages;

  GetConversationMessagesResponse({
    required this.status,
    required this.message,
    required this.messages,
  });

  factory GetConversationMessagesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetConversationMessagesResponseFromJson(json);
}

@JsonSerializable()
class Message {
  final String id;
  final String content;
  final String createdAt;
  final String? conversationId;
  final String? groupId;
  final String senderId;
  final Sender sender;
  @JsonKey(includeToJson: false, includeFromJson: false)
  final bool? isMe;
  @JsonKey(includeToJson: false, includeFromJson: false)
  final bool? isTyping;

  Message({
    required this.id,
    required this.content,
    required this.createdAt,
    this.conversationId,
    this.groupId,
    required this.senderId,
    required this.sender,
    this.isMe,
    this.isTyping,
  });

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);

  Message copyWith({
    String? id,
    String? content,
    String? createdAt,
    String? conversationId,
    String? senderId,
    Sender? sender,
    bool? isMe,
    bool? isTyping,
  }) => Message(
    id: id ?? this.id,
    content: content ?? this.content,
    createdAt: createdAt ?? this.createdAt,
    conversationId: conversationId ?? this.conversationId,
    senderId: senderId ?? this.senderId,
    sender: sender ?? this.sender,
    isMe: isMe ?? this.isMe,
    isTyping: isTyping ?? this.isTyping,
  );
}

@JsonSerializable()
class Sender {
  final String id;
  final String fullName;

  Sender({required this.id, required this.fullName});

  factory Sender.fromJson(Map<String, dynamic> json) => _$SenderFromJson(json);
}
