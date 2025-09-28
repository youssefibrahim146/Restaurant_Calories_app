import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_group_response.g.dart';

@JsonSerializable()
class CreateGroupResponse {
  final String status;
  final String message;
  final CreateGroupResponseData? data;

  CreateGroupResponse({required this.status, required this.message, required this.data});

  factory CreateGroupResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateGroupResponseFromJson(json);
}

@JsonSerializable()
class CreateGroupResponseData {
  final String id;
  final String name;
  final String createdAt;

  CreateGroupResponseData({required this.id, required this.name, required this.createdAt});

  factory CreateGroupResponseData.fromJson(Map<String, dynamic> json) =>
      _$CreateGroupResponseDataFromJson(json);
}
