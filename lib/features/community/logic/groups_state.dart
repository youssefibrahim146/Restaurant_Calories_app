import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/group/models/get_groups_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

part 'groups_state.freezed.dart';

@freezed
class GroupsState with _$GroupsState {
  const factory GroupsState.initial() = _Initial;
  const factory GroupsState.loading() = _Loading;
  const factory GroupsState.success(List<Conversation> groups) = _Success;
  const factory GroupsState.error(String message) = _Error;
}