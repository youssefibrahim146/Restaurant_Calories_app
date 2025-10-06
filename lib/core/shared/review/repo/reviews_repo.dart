import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/review/models/reviews_response.dart';
import 'package:restaurant_calorie/features/submit_review/data/models/submit_review_request.dart';
import 'package:restaurant_calorie/features/submit_review/data/models/submit_review_response.dart';

class ReviewsRepo {
  final ApiService _apiService;

  ReviewsRepo(this._apiService);

  Future<ApiResult<SubmitReviewResponse>> submitReview(SubmitReviewRequest body) async {
    try {
      final response = await _apiService.submitReview(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<ReviewsResponse>> getReviewsForRestaurant(String id) async {
    try {
      final response = await _apiService.getReviewsForRestaurant(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<String>> deleteReview(String id) async {
    try {
      await _apiService.deleteReview(id);
      return ApiResult.success(AppStrings.reviewDeletedSuccessfully);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
