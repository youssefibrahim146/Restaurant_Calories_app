// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPasswordResponse _$ResetPasswordResponseFromJson(
  Map<String, dynamic> json,
) => ResetPasswordResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : ResetPasswordResponseData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ResetPasswordResponseToJson(
  ResetPasswordResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

ResetPasswordResponseData _$ResetPasswordResponseDataFromJson(
  Map<String, dynamic> json,
) => ResetPasswordResponseData(message: json['message'] as String);

Map<String, dynamic> _$ResetPasswordResponseDataToJson(
  ResetPasswordResponseData instance,
) => <String, dynamic>{'message': instance.message};
