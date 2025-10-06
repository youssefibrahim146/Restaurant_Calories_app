import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'update_user_response.g.dart';

@JsonSerializable()
class UpdateUserResponse {
  final String status;
  final String? message;
  @JsonKey(name: 'data')
  final User? userData;

  UpdateUserResponse({required this.status, required this.message, required this.userData});

  factory UpdateUserResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserResponseFromJson(json);
}
