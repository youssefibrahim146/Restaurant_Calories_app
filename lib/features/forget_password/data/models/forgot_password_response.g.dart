// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordResponse _$ForgotPasswordResponseFromJson(
  Map<String, dynamic> json,
) => ForgotPasswordResponse(
  message: json['message'] as String,
  status: json['status'] as String,
  data: json['data'] == null
      ? null
      : ForgotPasswordResponseData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ForgotPasswordResponseToJson(
  ForgotPasswordResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'status': instance.status,
  'data': instance.data,
};

ForgotPasswordResponseData _$ForgotPasswordResponseDataFromJson(
  Map<String, dynamic> json,
) => ForgotPasswordResponseData(resetToken: json['resetToken'] as String);

Map<String, dynamic> _$ForgotPasswordResponseDataToJson(
  ForgotPasswordResponseData instance,
) => <String, dynamic>{'resetToken': instance.resetToken};
