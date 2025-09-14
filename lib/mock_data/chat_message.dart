class ChatMessage {
  final String message;
  final bool isMe;
  final String? senderName;
  final String? senderImage;

  ChatMessage({
    required this.message,
    required this.isMe,
    required this.senderName,
    required this.senderImage,
  });
}

List<ChatMessage> chatMessages = List.generate(
  10,
  (index) => ChatMessage(
    message: 'Guys! I just tried the new "Spicy Melt Burger" from BurgerZone 🔥🔥',
    isMe: index % 2 == 0,
    senderName: index % 2 != 0 ? "Omar" : null,
    senderImage: index % 2 == 0 ? "https://i.pravatar.cc/150?img=3" : null,
  ),
);
