import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/add_to_wishlist_request.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/add_to_wishlist_response.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/wishlist_response.dart';

class WishlistRepo {
  final ApiService _apiService;

  WishlistRepo(this._apiService);

  Future<ApiResult<AddToWishlistResponse>> addToWishlist(AddToWishlistRequest body) async {
    try {
      final response = await _apiService.addToWishlist(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<WishlistResponse>> getWishlist() async {
    try {
      final response = await _apiService.getWishlist();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<void>> removeFromWishlist(String id) async {
    try {
      await _apiService.deleteFromWishlist(id);
      return ApiResult.success(null);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
