import 'package:json_annotation/json_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'signup_response.g.dart';

@JsonSerializable()
class SignupResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final User? user;

  SignupResponse({required this.status, required this.message, this.user});

  factory SignupResponse.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseFromJson(json);
}
