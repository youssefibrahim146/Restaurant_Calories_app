import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/features/signup/data/models/signup_request_body.dart';
import 'package:restaurant_calorie/features/signup/data/models/signup_response.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_service.dart';

class SignupRepo {
  final ApiService _apiService;

  SignupRepo(this._apiService);

  Future<ApiResult<SignupResponse>> signup(SignupRequestBody body) async {
    try {
      final response = await _apiService.register(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
