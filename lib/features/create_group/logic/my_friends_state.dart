import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'my_friends_state.freezed.dart';

@freezed
class MyFriendsState with _$MyFriendsState {
  const factory MyFriendsState.initial() = _Initial;
  const factory MyFriendsState.loading() = _Loading;
  const factory MyFriendsState.success(List<User> friends) = _Success;
  const factory MyFriendsState.error(String error) = _Error;
}