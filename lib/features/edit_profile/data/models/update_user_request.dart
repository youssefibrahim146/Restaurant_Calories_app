import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_user_request.g.dart';

@JsonSerializable()
class UpdateUserRequest {
  final String fullName;

  UpdateUserRequest({required this.fullName});

  Map<String, dynamic> toJson() => _$UpdateUserRequestToJson(this);
}