import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class MessageBubble extends StatelessWidget {
  final bool isMe;
  final String text;
  final String? sender;
  final bool isTyping;

  const MessageBubble({
    super.key,
    required this.text,
    this.sender,
    required this.isMe,
    this.isTyping = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isTyping && !isMe) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(AppStrings.typing, style: TextStyles.font12Medium.copyWith(color: ColorsManager.primary)),
              SpinKitThreeInOut(color: ColorsManager.primary, size: 10),
            ],
          ),
        ),
      );
    }

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            // if (!isMe) ...[
            //   CircleAvatar(
            //     radius: 16,
            //     backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=3"),
            //   ),
            // ],
            Flexible(
              child: Container(
                // margin: const EdgeInsetsDirectional.all(4),
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 8, vertical: 16),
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
            // if (isMe) ...[
            //   8.margin,
            //   CircleAvatar(
            //     radius: 16,
            //     backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=5"),
            //   ),
            // ],
          ],
        ),
      ),
    );
  }
}
