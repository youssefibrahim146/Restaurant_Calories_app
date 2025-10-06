import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';

class DeleteUserRepo {
  final ApiService _apiService;

  DeleteUserRepo(this._apiService);

  Future<ApiResult<void>> deleteUser(String id) async {
    try {
      final response = await _apiService.deleteUser(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
