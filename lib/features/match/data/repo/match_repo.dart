import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meals_response.dart';

class MatchRepo {
  final ApiService _apiService;

  MatchRepo(this._apiService);

  Future<ApiResult<MealsResponse>> filterMeals({
    required String mealType,
    required int minCalories,
    required int maxCalories,
    String? restaurantName,
    required String dietaryPreferences,
    double? lat,
    double? lon,
    int? maxDistance,
  }) async {
    try {
      final response = await _apiService.filterMeals(
        mealType: mealType,
        minCalories: minCalories,
        maxCalories: maxCalories,
        restaurantName: restaurantName,
        dietaryPreferences: dietaryPreferences,
        lat: lat,
        lon: lon,
        maxDistance: maxDistance,
      );
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
