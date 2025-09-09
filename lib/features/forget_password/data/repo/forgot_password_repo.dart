import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/features/forget_password/data/models/forgot_password_response.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_service.dart';
import '../models/forgot_password_request_body.dart';

class ForgotPasswordRepo {
  final ApiService _apiService;

  ForgotPasswordRepo(this._apiService);

  Future<ApiResult<ForgotPasswordResponse>> forgotPassword(
    ForgotPasswordRequestBody body,
  ) async {
    try {
      final response = await _apiService.forgotPassword(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
