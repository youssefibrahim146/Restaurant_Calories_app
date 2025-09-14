import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request.g.dart';

@JsonSerializable()
class UpdateProfileRequest {
  final String username;
  final String location;

  UpdateProfileRequest({required this.username, required this.location});

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}
