import '../../../networking/api_error_handler.dart';
import '../../../networking/api_result.dart';
import '../../../networking/api_service.dart';
import '../models/meals_response.dart';

class MealsRepo {
  final ApiService _apiService;

  MealsRepo(this._apiService);

  Future<ApiResult<MealsResponse>> getMeals() async {
    try {
      final response = await _apiService.getMeals();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<MealsResponse>> getNearbyMeals(double latitude, double longitude, double? maxDistance) async {
    try {
      final response = await _apiService.getNearbyMeals(latitude, longitude, maxDistance);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
