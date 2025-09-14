import 'package:restaurant_calorie/mock_data/chat_message.dart';

enum ChatType { group, individual }

enum ChatStatus { read, unread }

class Chat {
  final String name;
  final String? imageUrl;
  final String lastMessage;
  final String time;
  final ChatStatus status;
  final ChatType type;
  final int? groupMembers;
  final List<ChatMessage> messages;

  Chat({
    required this.name,
    this.imageUrl,
    required this.lastMessage,
    required this.time,
    required this.status,
    required this.type,
    this.groupMembers,
    required this.messages,
  });
}

List<Chat> chats = List.generate(10, (index) {
  return Chat(
    name: "Chat $index",
    imageUrl: index % 2 == 0 ? "assets/images/download.jpeg" : null,
    lastMessage: "Last message $index",
    time: "05:34 PM",
    status: index % 2 == 0 ? ChatStatus.unread : ChatStatus.read,
    type: index % 2 == 0 ? ChatType.individual : ChatType.group,
    groupMembers: index % 2 != 0 ? 5 : null,
    messages: chatMessages,
  );
});
