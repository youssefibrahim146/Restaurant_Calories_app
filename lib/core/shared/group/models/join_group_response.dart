import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_group_response.g.dart';

@JsonSerializable()
class JoinGroupResponse {
  final String status;
  final String message;
  final JoinGroupResponseData? data;

  JoinGroupResponse({required this.status, required this.message, required this.data});

  factory JoinGroupResponse.fromJson(Map<String, dynamic> json) => _$JoinGroupResponseFromJson(json);
}

@JsonSerializable()
class JoinGroupResponseData {
  final String id;
  final String groupId;
  final String userId;

  JoinGroupResponseData({required this.id, required this.groupId, required this.userId});

  factory JoinGroupResponseData.fromJson(Map<String, dynamic> json) => _$JoinGroupResponseDataFromJson(json);
}