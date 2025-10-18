import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_cubit.dart';
import 'package:restaurant_calorie/features/chat/ui/chat_screen.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/groups_cubit.dart';

import '../../../../core/theming/colors.dart';

class ChatItem extends StatelessWidget {
  final Conversation conversation;
  final ChatType type;

  const ChatItem({super.key, required this.conversation, required this.type});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ConversationsCubit>().markConversationAsRead(conversation.id);
        // context.pushNamed(Routes.chatScreen, arguments: conversation);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MultiBlocProvider(
              providers: [
                BlocProvider(create: (context) => getIt<ChatCubit>()),
                BlocProvider.value(value: context.read<ConversationsCubit>()),
                BlocProvider.value(value: context.read<GroupsCubit>()),
              ],
              child: ChatScreen(conversation: conversation, type: type),
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(vertical: 4),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: const Color(0xFFF6F6F5))),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: const Color(0xFFCAE9C9),
                  child: Icon(
                    // chat.type == ChatType.group ? Icons.group : Icons.person_outline,
                    Icons.person_outline,
                    color: ColorsManager.primary,
                  ),
                ),
                if (conversation.newMessages)
                  PositionedDirectional(
                    end: 3,
                    top: 3,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: ColorsManager.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            4.margin,
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        conversation.name!,
                        style: TextStyles.font12Medium.copyWith(color: const Color(0xFF252725)),
                      ),
                      // Text(
                      //   chat.type == ChatType.group
                      //       ? "${chat.groupMembers} members"
                      //       : chat.status == ChatStatus.unread
                      //       ? "Unread"
                      //       : "",
                      //   style: TextStyles.font10.copyWith(
                      //     color: chat.type == ChatType.group
                      //         ? const Color(0xFF499F48)
                      //         : const Color(0xFFFF4141),
                      //   ),
                      // ),
                    ],
                  ),
                  5.margin,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Text(
                      //   chat.lastMessage,
                      //   style: TextStyles.font10.copyWith(color: const Color(0xFF6D6F6B)),
                      // ),
                      // Text(
                      //   chat.time,
                      //   style: TextStyles.font10.copyWith(color: const Color(0xFF6D6F6B)),
                      // ),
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
