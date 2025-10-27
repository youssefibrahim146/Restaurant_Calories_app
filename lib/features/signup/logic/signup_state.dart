import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_state.freezed.dart';

@freezed
abstract class SignupState<T> with _$SignupState<T> {
  const factory SignupState.initial({@Default(false) bool agree}) = _Initial;
  const factory SignupState.loading({@Default(false) bool agree}) = Loading;
  const factory SignupState.loaded({@Default(false) bool agree}) = Loaded;
  const factory SignupState.error(String message, {@Default(false) bool agree}) = Error;
}
