// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_groups_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGroupsResponse _$GetGroupsResponseFromJson(Map<String, dynamic> json) =>
    GetGroupsResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      groups: (json['data'] as List<dynamic>?)
          ?.map((e) => Conversation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetGroupsResponseToJson(GetGroupsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.groups,
    };
