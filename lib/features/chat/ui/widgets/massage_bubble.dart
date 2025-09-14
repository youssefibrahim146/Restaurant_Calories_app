import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.text,
    this.sender,
    required this.isMe,
  });
  final bool isMe;
  final String text;
  final String? sender;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0),
        child: Row(
          children: [
            if (!isMe) ...[
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=3",
                ),
              ),
            ],

            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 4,
                ),
                child: Container(
                  padding: const EdgeInsets.all(5),

                  decoration: BoxDecoration(
                    color: isMe
                        ? const Color(0xFFFFFFFF)
                        : const Color(0xFFF4FAF3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (sender != null)
                        Padding(
                          padding: const EdgeInsets.all(2),
                          child: Text(
                            sender!,
                            style: TextStyles.font12.copyWith(
                              color: const Color(0xFF306C30),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          text,
                          style: TextStyles.font12.copyWith(
                            color: const Color(0xFF0D0D0D),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            if (isMe) ...[
              const SizedBox(width: 6),
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=5",
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
