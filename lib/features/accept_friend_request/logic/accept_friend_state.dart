import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'accept_friend_state.freezed.dart';

@freezed
class AcceptFriendState with _$AcceptFriendState {
  const factory AcceptFriendState.initial() = _Initial;
  const factory AcceptFriendState.loading() = _Loading;
  const factory AcceptFriendState.success(List<User> users) = _Success;
  const factory AcceptFriendState.error(String error) = _Error;
}