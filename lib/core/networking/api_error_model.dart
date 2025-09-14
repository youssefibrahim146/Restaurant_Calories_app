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

    switch (json['data']) {
      case Map _:
        errorsMsg = Error.fromJson(json['data']);
        break;
      case List _:
        final errors = json['data'] as List;
        final List<Error> errorMessages = [];
        for (var error in errors) {
          errorMessages.add(Error.fromJson(error));
        }
        errorsMsg = errorMessages.isEmpty ? null : errorMessages.join(', ');
        break;
      case String _:
        final errors = json['data'] as String;
        errorsMsg = errors.isEmpty ? null : errors;
        break;
      default:
        errorsMsg = null;
        break;
    }

    return ApiErrorModel(
      statusCode: statusCode,
      status: json['status'] ?? 'Unknown Code',
      message: json['message'] ?? 'Something went wrong..! Please try again.',
      errors: errorsMsg,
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
