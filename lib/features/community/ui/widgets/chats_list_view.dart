import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/chat/ui/chat_screen.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_state.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/chat_item_skeleton.dart';

import 'chat_item.dart';

enum TabType { all, groups, friends }

class ChatsListView extends StatelessWidget {
  final TabType tabType;
  final ChatType type;
  final List<Conversation> conversations;
  final VoidCallback? onAddPressed;
  final String emptyText;

  const ChatsListView({
    super.key,
    required this.tabType,
    required this.type,
    this.onAddPressed,
    required this.conversations,
    required this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        conversations.isEmpty
            ? _buildEmptyScrollable(
                child: Center(child: Text(emptyText, textAlign: TextAlign.center)),
              )
            : ListView.separated(
                itemCount: conversations.length,
                itemBuilder: (context, index) =>
                    ChatItem(conversation: conversations[index], type: type),
                separatorBuilder: (context, index) => 4.margin,
              ),
        if (tabType != TabType.all)
          PositionedDirectional(
            bottom: 40,
            end: 16,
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

  Widget _buildEmptyScrollable({Widget? child}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: child ?? SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
