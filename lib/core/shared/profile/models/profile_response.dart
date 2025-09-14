import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'profile_response.g.dart';

@JsonSerializable()
class ProfileResponse {
  final String status;
  final String? message;
  final ProfileResponseData? data;

  ProfileResponse({required this.status, this.message, this.data});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) => _$ProfileResponseFromJson(json);
}

@JsonSerializable()
class ProfileResponseData {
  final String id;
  final String userId;
  final String username;
  final String? location;
  final String? bio;
  final User user;

  ProfileResponseData({
    required this.id,
    required this.userId,
    required this.username,
    this.location,
    this.bio,
    required this.user,
  });

  factory ProfileResponseData.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseDataFromJson(json);
}
