import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  int? statusCode;
  String? status;
  String? message;
  @JsonKey(name: 'data')
  dynamic errors;

  ApiErrorModel({this.statusCode, this.status, this.message, this.errors});

  factory ApiErrorModel.fromJson(Map<String, dynamic> json, {int? statusCode}) {
    dynamic errorsMsg;

    if (json['data'] is Map<String, dynamic>) {
      final error = Error.fromJson(json['data']);
      errorsMsg = error.msg;
    } else if (json['data'] is List) {
      final errors = (json['data'] as List)
          .map((e) => Error.fromJson(e as Map<String, dynamic>))
          .toList();

      errorsMsg = errors.map((e) => e.msg).whereType<String>().join(', ');
    } else if (json['data'] is String) {
      errorsMsg = json['data'];
    } else {
      errorsMsg = null;
    }

    return ApiErrorModel(
      statusCode: statusCode,
      status: json['status'] ?? 'Unknown Code',
      message: errorsMsg?.isNotEmpty == true
          ? errorsMsg
          : json['message'] ?? 'Something went wrong..! Please try again.',
      errors: json['data'],
    );
  }
}

@JsonSerializable()
class Error {
  String? type;
  String? value;
  String? msg;
  String? path;
  String? location;

  Error({this.type, this.value, this.msg, this.path, this.location});

  factory Error.fromJson(Map<String, dynamic> json) => _$ErrorFromJson(json);

  /// Returns a [String] containing all the error message
  String get message {
    return "The value '$value' is invalid. $msg for the '$path' field in the request $location.";
  }
}
