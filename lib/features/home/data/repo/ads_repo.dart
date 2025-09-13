import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/features/home/data/models/ads_response.dart';

import '../../../../core/networking/api_error_handler.dart';

class AdsRepo {
  final ApiService _apiService;

  AdsRepo(this._apiService);

  Future<ApiResult<AdsResponse>> getAds() async {
    try {
      final response = await _apiService.getAds();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
