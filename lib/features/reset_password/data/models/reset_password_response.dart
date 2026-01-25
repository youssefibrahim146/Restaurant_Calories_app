import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_response.g.dart';

@JsonSerializable()
class ResetPasswordResponse {
  final String status;
  final String message;
  final ResetPasswordResponseData? data;

  ResetPasswordResponse({required this.status, required this.message, required this.data});

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseFromJson(json);
}

@JsonSerializable()
class ResetPasswordResponseData {
  final String message;

  ResetPasswordResponseData({required this.message});

  factory ResetPasswordResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseDataFromJson(json);
}
