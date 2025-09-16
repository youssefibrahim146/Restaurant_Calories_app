import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/mock_data/chat.dart';

import 'chat_item.dart';

enum TabType { all, groups, friends }

class ChatsListView extends StatelessWidget {
  final TabType tabType;
  final VoidCallback? onAddPressed;

  const ChatsListView({super.key, required this.tabType, this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView.separated(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            return ChatItem(chat: chats[index]);
          },
          separatorBuilder: (context, index) => 4.margin,
        ),
        if (tabType != TabType.all)
          Positioned(
            bottom: 40,
            right: 16,
            child: FloatingActionButton(
              onPressed: onAddPressed,
              backgroundColor: ColorsManager.primary,
              foregroundColor: const Color(0xFFFBFBFB),
              shape: CircleBorder(),
              elevation: 0,
              child: Icon(Icons.add),
            ),
          ),
      ],
    );
  }
}
