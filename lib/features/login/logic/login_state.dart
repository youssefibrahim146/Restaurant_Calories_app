import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

@freezed
abstract class LoginState<T> with _$LoginState<T> {
  const factory LoginState.initial({@Default(false) bool rememberMe}) = _Initial;
  const factory LoginState.loading({@Default(false) bool rememberMe}) = Loading;
  const factory LoginState.success({@Default(false) bool rememberMe}) = Success;
  const factory LoginState.error(String message, {@Default(false) bool rememberMe}) = Error;
}
