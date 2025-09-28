import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_group_request.g.dart';

@JsonSerializable()
class CreateGroupRequest {
  final String name;

  CreateGroupRequest({required this.name});

  Map<String, dynamic> toJson() => _$CreateGroupRequestToJson(this);
}