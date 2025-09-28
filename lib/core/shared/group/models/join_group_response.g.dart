// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinGroupResponse _$JoinGroupResponseFromJson(Map<String, dynamic> json) =>
    JoinGroupResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : JoinGroupResponseData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$JoinGroupResponseToJson(JoinGroupResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

JoinGroupResponseData _$JoinGroupResponseDataFromJson(
  Map<String, dynamic> json,
) => JoinGroupResponseData(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  userId: json['userId'] as String,
);

Map<String, dynamic> _$JoinGroupResponseDataToJson(
  JoinGroupResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'userId': instance.userId,
};
