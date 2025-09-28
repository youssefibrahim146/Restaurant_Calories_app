import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/features/community/data/models/create_story_request.dart';
import 'package:restaurant_calorie/features/community/data/models/create_story_response.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';

class StoriesRepo {
  final ApiService _apiService;

  StoriesRepo(this._apiService);

  Future<ApiResult<CreateStoryResponse>> createStory(CreateStoryRequest body) async {
    try {
      final response = await _apiService.createStory(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<StoriesResponse>> getStories() async {
    try {
      final response = await _apiService.getStories();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
