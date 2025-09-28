import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'all_users_state.freezed.dart';

@freezed
class AllUsersState with _$AllUsersState {
  const factory AllUsersState.initial() = _Initial;
  const factory AllUsersState.loading() = _Loading;
  const factory AllUsersState.success(List<User> users) = _Success;
  const factory AllUsersState.error(String error) = _Error;
}