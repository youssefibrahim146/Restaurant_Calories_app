import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'get_all_users_response.g.dart';

@JsonSerializable()
class GetAllUsersResponse {
  final String status;
  @JsonKey(name: 'data')
  final List<User>? users;

  GetAllUsersResponse({required this.status, required this.users});

  factory GetAllUsersResponse.fromJson(Map<String, dynamic> json) => _$GetAllUsersResponseFromJson(json);
}
