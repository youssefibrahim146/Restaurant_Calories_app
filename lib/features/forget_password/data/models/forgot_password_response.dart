import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_response.g.dart';

@JsonSerializable()
class ForgotPasswordResponse {
  final String message;
  final String status;
  final ForgotPasswordResponseData? data;

  ForgotPasswordResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordResponseFromJson(json);
}

@JsonSerializable()
class ForgotPasswordResponseData {
  final String resetToken;

  ForgotPasswordResponseData({required this.resetToken});

  factory ForgotPasswordResponseData.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordResponseDataFromJson(json);
}
