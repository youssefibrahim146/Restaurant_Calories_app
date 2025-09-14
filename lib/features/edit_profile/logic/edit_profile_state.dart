import 'package:freezed_annotation/freezed_annotation.dart';

part 'edit_profile_state.freezed.dart';

@freezed
class EditProfileState with _$EditProfileState {
  const factory EditProfileState.initial() = _Initial;
  const factory EditProfileState.loading() = Loading;
  const factory EditProfileState.success() = Success;
  const factory EditProfileState.error(String message) = Error;
}