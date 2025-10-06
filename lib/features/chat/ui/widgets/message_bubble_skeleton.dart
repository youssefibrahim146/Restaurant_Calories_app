import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MessageBubbleSkeleton extends StatelessWidget {
  final bool isMe;

  const MessageBubbleSkeleton({super.key, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Row(
          children: [
            if (!isMe) ...[const CircleAvatar(radius: 16, backgroundColor: Colors.grey)],
            Flexible(
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  margin: const EdgeInsetsDirectional.all(4),
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            if (isMe) ...[
              const SizedBox(width: 8),
              const CircleAvatar(radius: 16, backgroundColor: Colors.grey),
            ],
          ],
        ),
      ),
    );
  }
}
