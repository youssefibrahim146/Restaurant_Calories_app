import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import 'package:restaurant_calorie/features/chat/ui/widgets/chat_input.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/image_massage.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/massage_bubble.dart';

class ChatScreen extends StatelessWidget {
  final String title;
  final bool isGroup;

  const ChatScreen({Key? key, required this.title, this.isGroup = false})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                AppStrings.arrowLeft,
                height: 24,
                width: 24,
              ),
            ),
            8.margin,
            isGroup
                ? SizedBox()
                : CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=5",
                    ),
                  ),

            8.margin,
            Text(
              title,
              style: isGroup
                  ? TextStyles.font18SemiBold.copyWith(
                      color: const Color(0xFF000000),
                    )
                  : TextStyles.font14Medium.copyWith(
                      color: const Color(0xFF101010),
                    ),
            ),
          ],
        ),
        actions: isGroup
            ? [
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: SvgPicture.asset(
                    AppStrings.notificationss,
                    height: 20,
                    width: 20,
                  ),
                ),
              ]
            : null,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              reverse: true,
              children: isGroup
                  ? [
                      MessageBubble(
                        text:
                            "Guys! I just tried the new 'Spicy Melt Burger' from BurgerZone",
                        isMe: true,
                      ),
                      ImageMessage(),
                      MessageBubble(
                        text:
                            "OMG! I saw that ad yesterday! Was it really that spicy?",
                        isMe: false,
                        sender: "Laila",
                      ),
                      MessageBubble(
                        text: "Rate it from 1 to 'my mouth is on fire'",
                        isMe: false,
                        sender: "Ali",
                      ),
                      MessageBubble(
                        text:
                            "I'd say it's an 8! The sauce hits hard, but it’s sooo good",
                        isMe: true,
                      ),
                      MessageBubble(
                        text:
                            "Okay I’m convinced. Who’s up for trying it together tomorrow?",
                        isMe: false,
                        sender: "Omar",
                      ),
                      MessageBubble(
                        text:
                            "Count me in! Let’s do dinner? Also... Ali, no backing out this time",
                        isMe: false,
                        sender: "Laila",
                      ),
                    ]
                  : [
                      MessageBubble(
                        text:
                            "Hi! I saw your listing for the two-bedroom apartment on Green Street. Is it still available?",
                        isMe: true,
                      ),
                    ],
            ),
          ),
          ChatInput(),
        ],
      ),
    );
  }
}
