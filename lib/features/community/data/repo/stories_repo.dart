import 'package:dio/dio.dart';
import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/features/community/data/models/create_story_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_stories_by_user_response.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';

class StoriesRepo {
  final ApiService _apiService;

  StoriesRepo(this._apiService);

  Future<ApiResult<CreateStoryResponse>> createStory({
    required String content,
    required String userId,
    required String expiresAt,
    required MultipartFile image,
  }) async {
    try {
      final response = await _apiService.createStory(content, userId, expiresAt, image);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<StoriesResponse>> getStories() async {
    try {
      final response = await _apiService.getFriendsStories();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetStoriesByUserResponse>> getStoriesByUser(String id) async {
    try {
      final response = await _apiService.getStoriesByUser(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
