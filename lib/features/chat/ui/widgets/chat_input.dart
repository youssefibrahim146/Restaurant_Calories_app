import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_cubit.dart';
import 'package:restaurant_calorie/features/chat/ui/chat_screen.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

class ChatInput extends StatelessWidget {
  final Conversation conversation;
  final ChatType type;

  const ChatInput({super.key, required this.conversation, required this.type});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(16),
      child: Row(
        children: [
          Expanded(
            child: AppTextFormField(
              controller: context.read<ChatCubit>().contentController,
              hintText: AppStrings.sendAMessage,
              borderRadius: 8,
              hintTextColor: const Color(0xFFAFB2AE),
              borderColor: const Color(0xFF8C8C8C),
              keyboardType: TextInputType.text,
              onChanged: (value) {
                context.read<ChatCubit>().emitTyping();
              },
            ),
          ),
          4.margin,
          GestureDetector(
            onTap: () {
              if(type == ChatType.conversation) {
                context.read<ChatCubit>().sendMessage(conversation);
              }else {
                context.read<ChatCubit>().sendGroupMessage(conversation);
              }
            },
            child: SvgPicture.asset(AppAssets.sendButton, height: 40, width: 40, matchTextDirection: true,),
          ),
        ],
      ),
    );
  }
}
