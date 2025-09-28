import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/friends/models/get_all_users_response.dart';

class GetAllUsersRepo {
  final ApiService _apiService;

  GetAllUsersRepo(this._apiService);

  Future<ApiResult<GetAllUsersResponse>> getAllUsers() async {
    try {
      final response = await _apiService.getAllUsers();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
