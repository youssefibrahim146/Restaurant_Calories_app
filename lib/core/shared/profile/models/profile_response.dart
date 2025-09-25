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

  ProfileResponse copyWith({
    String? status,
    String? message,
    ProfileResponseData? data,
  }) {
    return ProfileResponse(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}

@JsonSerializable()
class ProfileResponseData {
  final String id;
  final String userId;
  final String username;
  final double? latitude;
  final double? longitude;
  final String? bio;
  final User user;
  @JsonKey(includeToJson: false, includeFromJson: false)
  final String? address;

  ProfileResponseData({
    required this.id,
    required this.userId,
    required this.username,
    this.latitude,
    this.longitude,
    this.bio,
    required this.user,
    this.address,
  });

  factory ProfileResponseData.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseDataFromJson(json);


  ProfileResponseData copyWith({
    String? id,
    String? userId,
    String? username,
    double? latitude,
    double? longitude,
    String? bio,
    User? user,
    String? address,
  }) {
    return ProfileResponseData(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      bio: bio ?? this.bio,
      user: user ?? this.user,
      address: address ?? this.address,
    );
  }
}
