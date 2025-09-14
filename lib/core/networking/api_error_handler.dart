import 'package:dio/dio.dart';

import 'api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      final response = error.response;

      switch (error.type) {
        case DioExceptionType.connectionError:
          return ApiErrorModel(
            statusCode: response?.statusCode,
            message: "Connection to server failed",
          );
        case DioExceptionType.cancel:
          return ApiErrorModel(
            statusCode: response?.statusCode,
            message: "Request to the server was cancelled",
          );
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(
            statusCode: response?.statusCode,
            message: "Connection timeout with the server",
          );
        case DioExceptionType.unknown:
          return ApiErrorModel(
            statusCode: response?.statusCode,
            message: "Connection to the server failed due to internet connection",
          );
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(
            statusCode: response?.statusCode,
            message: "Receive timeout in connection with the server",
          );
        case DioExceptionType.badResponse:
          return _handleError(response?.data, response?.statusCode);
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(
            statusCode: response?.statusCode,
            message: "Send timeout in connection with the server",
          );
        default:
          return ApiErrorModel(statusCode: response?.statusCode, message: "Something went wrong");
      }
    } else {
      return ApiErrorModel(message: "Unknown error occurred");
    }
  }
}

ApiErrorModel _handleError(dynamic data, int? statusCode) =>
    ApiErrorModel.fromJson(data, statusCode: statusCode);
