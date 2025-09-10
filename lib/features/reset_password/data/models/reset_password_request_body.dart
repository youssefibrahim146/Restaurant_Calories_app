import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_request_body.g.dart';

@JsonSerializable()
class ResetPasswordRequestBody {
  final String token;
  final String newPassword;

  ResetPasswordRequestBody({required this.token, required this.newPassword});

  Map<String, dynamic> toJson() => _$ResetPasswordRequestBodyToJson(this);
}
