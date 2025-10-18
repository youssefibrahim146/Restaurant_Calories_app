import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_cubit.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_state.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/chat_input.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/massage_bubble.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/groups_cubit.dart';

import 'widgets/message_bubble_skeleton.dart';

enum ChatType { conversation, group }

class ChatScreen extends StatefulWidget {
  final Conversation conversation;
  final ChatType type;

  const ChatScreen({super.key, required this.conversation, required this.type});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.type == ChatType.conversation) {
      context.read<ChatCubit>().selectConversation(widget.conversation);
    } else {
      context.read<ChatCubit>().checkIsMember(widget.conversation);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (widget.type == ChatType.conversation) {
          context.read<ConversationsCubit>().markConversationAsRead(widget.conversation.id);
        } else {
          context.read<GroupsCubit>().markGroupsAsRead(widget.conversation.id);
        }
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: widget.conversation.name ?? '',
          onBack: () {
            if (widget.type == ChatType.conversation) {
              context.read<ConversationsCubit>().markConversationAsRead(widget.conversation.id);
            } else {
              context.read<GroupsCubit>().markGroupsAsRead(widget.conversation.id);
            }
          },
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => SizedBox.shrink(),
                    loading: () => ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) => MessageBubbleSkeleton(isMe: index % 2 == 0),
                    ),
                    loaded: (messages) {
                      return ListView.builder(
                        padding: const EdgeInsetsDirectional.all(12),
                        reverse: true,
                        itemCount: messages.length,
                        itemBuilder: (context, index) => MessageBubble(
                          text: messages[index].content,
                          isMe: messages[index].isMe!,
                          sender: messages[index].sender.fullName,
                          isTyping: messages[index].isTyping ?? false,
                        ),
                      );
                    },
                    notAMember: () => Padding(
                      padding: const EdgeInsetsDirectional.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.notInGroupMessage,
                            style: TextStyles.font20SemiBold.copyWith(color: ColorsManager.primary),
                          ),
                          16.margin,
                          AppButton(
                            buttonText: AppStrings.joinGroupButton,
                            buttonWidth: MediaQuery.of(context).size.width,
                            onPressed: () =>
                                context.read<ChatCubit>().joinGroup(widget.conversation),
                          ),
                        ],
                      ),
                    ),
                    membersLoading: () => SizedBox.shrink(),
                    error: (message) => SizedBox.shrink(),
                  );
                },
              ),
            ),
            BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                return state.maybeWhen(
                  notAMember: () => SizedBox.shrink(),
                  membersLoading: () => SizedBox.shrink(),
                  orElse: () => ChatInput(conversation: widget.conversation, type: widget.type),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
