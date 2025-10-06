import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_user_request.g.dart';

@JsonSerializable()
class UpdateUserRequest {
  final String? fullName;
  final String? password;

  UpdateUserRequest({this.fullName, this.password});

  Map<String, dynamic> toJson() => _$UpdateUserRequestToJson(this);
}
