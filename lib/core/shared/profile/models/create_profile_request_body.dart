import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_profile_request_body.g.dart';

@JsonSerializable()
class CreateProfileRequestBody {
  final String username;
  final double? latitude;
  final double? longitude;
  final String? bio;

  CreateProfileRequestBody({required this.username, this.latitude, this.longitude, this.bio});

  Map<String, dynamic> toJson() => _$CreateProfileRequestBodyToJson(this);
}
