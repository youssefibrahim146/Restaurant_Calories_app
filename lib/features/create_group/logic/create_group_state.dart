import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_group_state.freezed.dart';

@freezed
class CreateGroupState with _$CreateGroupState {
  const factory CreateGroupState.initial() = _Initial;
  const factory CreateGroupState.loading() = Loading;
  const factory CreateGroupState.success() = Success;
  const factory CreateGroupState.error(String message) = Error;
}