import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/features/chat/data/models/get_conversation_messages_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_request.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_response.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_request.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_response.dart';

class ChatRepo {
  final ApiService _apiService;

  ChatRepo(this._apiService);

  Future<ApiResult<SendMessageResponse>> sendMessage(SendMessageRequest body, String id) async {
    try {
      final response = await _apiService.sendMessage(body, id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetConversationMessagesResponse>> getConversationMessages(String id) async {
    try {
      final response = await _apiService.getMessages(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
