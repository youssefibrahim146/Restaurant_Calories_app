// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorModel _$ApiErrorModelFromJson(Map<String, dynamic> json) =>
    ApiErrorModel(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      status: json['status'] as String?,
      message: json['message'] as String?,
      errors: json['data'],
    );

Map<String, dynamic> _$ApiErrorModelToJson(ApiErrorModel instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'status': instance.status,
      'message': instance.message,
      'data': instance.errors,
    };

Error _$ErrorFromJson(Map<String, dynamic> json) => Error(
  type: json['type'] as String?,
  value: json['value'] as String?,
  msg: json['msg'] as String?,
  path: json['path'] as String?,
  location: json['location'] as String?,
);

Map<String, dynamic> _$ErrorToJson(Error instance) => <String, dynamic>{
  'type': instance.type,
  'value': instance.value,
  'msg': instance.msg,
  'path': instance.path,
  'location': instance.location,
};
