import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_state.dart';

class LoadOrCreateConversationBlocListener extends StatelessWidget {
  final VoidCallback? onReturnToAll;

  const LoadOrCreateConversationBlocListener({super.key, this.onReturnToAll});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConversationsCubit, ConversationsState>(
      listenWhen: (previous, current) =>
          current is ConversationFoundOrCreated ||
          current is ConversationLoading ||
          current is Loaded ||
          current is Error,
      listener: (context, state) {
        state.whenOrNull(
          conversationFoundOrCreated: (conversation) {
            onReturnToAll?.call();
          },
          conversationLoading: () {
            context.showLoadingDialog();
          },
          loaded: (conversations) {},
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
