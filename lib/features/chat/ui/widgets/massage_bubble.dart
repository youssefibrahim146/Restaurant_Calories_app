import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class MessageBubble extends StatelessWidget {
  final bool isMe;
  final String text;
  final String? sender;

  const MessageBubble({super.key, required this.text, this.sender, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (!isMe) ...[
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=3"),
              ),
            ],
            Flexible(
              child: Container(
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                decoration: BoxDecoration(
                  color: isMe ? const Color(0xFFCAE9C9) : const Color(0xFFF4FAF3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (sender != null)
                      Text(
                        sender!,
                        style: TextStyles.font12Medium.copyWith(color: const Color(0xFF306C30)),
                      ),
                    if (sender != null) 6.margin,
                    Text(text, style: TextStyles.font10.copyWith(color: const Color(0xFF454644))),
                  ],
                ),
              ),
            ),
            if (isMe) ...[
              8.margin,
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=5"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
