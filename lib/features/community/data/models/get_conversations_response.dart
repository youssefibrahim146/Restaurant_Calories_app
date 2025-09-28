import 'package:freezed_annotation/freezed_annotation.dart';

import 'member.dart';

part 'get_conversations_response.g.dart';

@JsonSerializable()
class GetConversationsResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<Conversation>? conversations;

  GetConversationsResponse({
    required this.status,
    required this.message,
    required this.conversations,
  });

  factory GetConversationsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetConversationsResponseFromJson(json);
}

@JsonSerializable()
class Conversation {
  final String id;
  final String createdAt;
  final List<Member> members;
  final String? name;
  @JsonKey(includeToJson: false, includeFromJson: false)
  final bool newMessages;

  Conversation({
    required this.id,
    required this.createdAt,
    required this.members,
    this.name,
    this.newMessages = false,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) => _$ConversationFromJson(json);

  Conversation copyWith({
    String? id,
    String? createdAt,
    List<Member>? members,
    String? name,
    bool? newMessages,
  }) => Conversation(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    members: members ?? this.members,
    name: name ?? this.name,
    newMessages: newMessages ?? this.newMessages,
  );
}
