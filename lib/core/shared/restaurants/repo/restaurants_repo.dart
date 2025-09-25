import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_response.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurants_response.dart';

class RestaurantsRepo {
  final ApiService _apiService;

  RestaurantsRepo(this._apiService);

  Future<ApiResult<RestaurantResponse>> getRestaurantById(String id) async {
    try {
      final response = await _apiService.getRestaurantById(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<RestaurantsResponse>> getRestaurantsByType(String type) async {
    try {
      final response = await _apiService.getRestaurantsByType(type);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
