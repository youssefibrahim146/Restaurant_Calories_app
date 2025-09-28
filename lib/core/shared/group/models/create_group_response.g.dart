// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateGroupResponse _$CreateGroupResponseFromJson(Map<String, dynamic> json) =>
    CreateGroupResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : CreateGroupResponseData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$CreateGroupResponseToJson(
  CreateGroupResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

CreateGroupResponseData _$CreateGroupResponseDataFromJson(
  Map<String, dynamic> json,
) => CreateGroupResponseData(
  id: json['id'] as String,
  name: json['name'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$CreateGroupResponseDataToJson(
  CreateGroupResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'createdAt': instance.createdAt,
};
