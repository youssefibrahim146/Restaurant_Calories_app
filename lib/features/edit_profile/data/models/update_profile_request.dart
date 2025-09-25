import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request.g.dart';

@JsonSerializable()
class UpdateProfileRequest {
  final String username;
  final double? latitude;
  final double? longitude;

  UpdateProfileRequest({required this.username, this.latitude, this.longitude});

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}
