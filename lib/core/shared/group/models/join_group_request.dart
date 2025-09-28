import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_group_request.g.dart';

@JsonSerializable()
class JoinGroupRequest {
  final String groupId;

  JoinGroupRequest({required this.groupId});

  Map<String, dynamic> toJson() => _$JoinGroupRequestToJson(this);
}
