import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_converstaion_by_users_response.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_request.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_response.dart';

class ConversationRepo {
  final ApiService _apiService;

  ConversationRepo(this._apiService);

  Future<ApiResult<StartConversationResponse>> startConversation(
    StartConversationRequest body,
  ) async {
    try {
      final response = await _apiService.startConversation(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetConversationsResponse>> getConversations() async {
    try {
      final response = await _apiService.getConversations();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetConversationByUsersResponse>> getConversationByUsers(String userId) async {
    try {
      final response = await _apiService.getConversationByUsers(userId);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
