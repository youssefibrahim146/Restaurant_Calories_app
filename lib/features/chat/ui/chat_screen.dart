import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import 'package:restaurant_calorie/features/chat/ui/widgets/chat_input.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/massage_bubble.dart';

import '../../../mock_data/chat.dart';

class ChatScreen extends StatelessWidget {
  final Chat chat;

  const ChatScreen({super.key, required this.chat});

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
              child: SvgPicture.asset(AppStrings.arrowLeft, height: 24, width: 24),
            ),
            8.margin,
            chat.type == ChatType.group
                ? SizedBox()
                : CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=5"),
                  ),

            8.margin,
            Text(
              chat.name,
              style: chat.type == ChatType.group
                  ? TextStyles.font18SemiBold.copyWith(color: const Color(0xFF101010))
                  : TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
            ),
          ],
        ),
        actions: chat.type == ChatType.group
            ? [
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: SvgPicture.asset(AppStrings.notificationsIcon, height: 20, width: 20),
                ),
              ]
            : null,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              reverse: true,
              itemCount: chat.messages.length,
              itemBuilder: (context, index) => MessageBubble(
                text: chat.messages[index].message,
                isMe: chat.messages[index].isMe,
                sender: chat.messages[index].senderName,
              ),
            ),
          ),
          ChatInput(),
        ],
      ),
    );
  }
}
