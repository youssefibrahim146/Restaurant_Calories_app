import 'package:flutter/foundation.dart';
import 'package:restaurant_calorie/features/location_search/data/networking/mapbox_api_constants.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../models/mapbox_search_response.dart';
import '../networking/mapbox_api_service.dart';

class LocationSearchRepo {
  final MapboxApiService _apiService;

  LocationSearchRepo(this._apiService);

  Future<ApiResult<MapboxSearchResponse>> searchPlaces(String query, String? language) async {
    try {
      final response = await _apiService.searchPlaces(
        query,
        kReleaseMode ? MapboxApiConstants.kMapboxApiKey : MapboxApiConstants.apiKey,
        null,
        null,
        null,
        language,
      );
      return ApiResult.success(response.data);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
