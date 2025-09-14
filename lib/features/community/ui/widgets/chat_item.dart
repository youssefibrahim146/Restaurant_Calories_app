import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../../../../core/theming/colors.dart';
import '../../../../mock_data/chat.dart';

class ChatItem extends StatelessWidget {
  final Chat chat;

  const ChatItem({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(Routes.chatScreen, arguments: chat),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: const Color(0xFFF6F6F5))),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFCAE9C9),
              backgroundImage: chat.imageUrl != null ? AssetImage(chat.imageUrl!) : null,
              child: chat.imageUrl == null
                  ? Icon(
                      chat.type == ChatType.group ? Icons.group : Icons.person_outline,
                      color: ColorsManager.primary,
                    )
                  : null,
            ),
            4.margin,
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.name,
                        style: TextStyles.font12Medium.copyWith(color: const Color(0xFF252725)),
                      ),
                      Text(
                        chat.type == ChatType.group
                            ? "${chat.groupMembers} members"
                            : chat.status == ChatStatus.unread
                            ? "Unread"
                            : "",
                        style: TextStyles.font10.copyWith(
                          color: chat.type == ChatType.group
                              ? const Color(0xFF499F48)
                              : const Color(0xFFFF4141),
                        ),
                      ),
                    ],
                  ),
                  5.margin,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.lastMessage,
                        style: TextStyles.font10.copyWith(color: const Color(0xFF6D6F6B)),
                      ),
                      Text(
                        chat.time,
                        style: TextStyles.font10.copyWith(color: const Color(0xFF6D6F6B)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
