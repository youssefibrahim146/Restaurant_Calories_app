import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

part 'conversations_state.freezed.dart';

@freezed
class ConversationsState with _$ConversationsState {
  const factory ConversationsState.initial() = _Initial;
  const factory ConversationsState.loading() = _Loading;
  const factory ConversationsState.loaded(List<Conversation> conversations) = Loaded;
  const factory ConversationsState.error(String message) = Error;

  const factory ConversationsState.conversationFoundOrCreated(Conversation conversation) = ConversationFoundOrCreated;
  const factory ConversationsState.conversationLoading() = ConversationLoading;
}
