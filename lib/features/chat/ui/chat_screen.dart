import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_cubit.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_state.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/chat_input.dart';
import 'package:restaurant_calorie/features/chat/ui/widgets/massage_bubble.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';

import 'widgets/message_bubble_skeleton.dart';

class ChatScreen extends StatefulWidget {
  final Conversation conversation;

  const ChatScreen({super.key, required this.conversation});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().selectConversation(widget.conversation);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        context.read<ConversationsCubit>().markConversationAsRead(widget.conversation.id);
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: widget.conversation.name ?? '',
          onBack: () {
            context.read<ConversationsCubit>().markConversationAsRead(widget.conversation.id);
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
                    error: (message) => SizedBox.shrink(),
                  );
                },
              ),
            ),
            ChatInput(conversation: widget.conversation),
          ],
        ),
      ),
    );
  }
}
