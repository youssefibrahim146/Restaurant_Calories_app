import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/chat/data/models/get_conversation_messages_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

part 'chat_state.freezed.dart';

@freezed
class ChatState with _$ChatState {
  const factory ChatState.initial() = _Initial;
  const factory ChatState.loading() = _Loading;
  const factory ChatState.loaded(List<Message> messages) = _Loaded;
  const factory ChatState.error(String message) = _Error;
  const factory ChatState.notAMember() = _NotAMember;
  const factory ChatState.membersLoading() = _MembersLoading;
}
