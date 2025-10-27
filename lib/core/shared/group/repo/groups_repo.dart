import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/group/models/create_group_response.dart';
import 'package:restaurant_calorie/features/chat/data/models/get_conversation_messages_response.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_request.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_group_members_response.dart';

import '../models/create_group_request.dart';
import '../models/get_groups_response.dart';
import '../models/join_group_request.dart';
import '../models/join_group_response.dart';

class GroupsRepo {
  final ApiService _apiService;

  GroupsRepo(this._apiService);

  Future<ApiResult<CreateGroupResponse>> createGroup(CreateGroupRequest body) async {
    try {
      final response = await _apiService.createGroup(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetGroupsResponse>> getGroups() async {
    try {
      final response = await _apiService.getGroups();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetGroupsResponse>> getMyGroups() async {
    try {
      final response = await _apiService.getMyGroups();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<JoinGroupResponse>> joinGroup(JoinGroupRequest body) async {
    try {
      final response = await _apiService.joinGroup(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<SendMessageResponse>> sendMessage(SendMessageRequest body) async {
    try {
      final response = await _apiService.sendGroupMessage(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetConversationMessagesResponse>> getGroupMessages(String id) async {
    try {
      final response = await _apiService.getGroupMessages(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<GetGroupMembersResponse>> getGroupMembers(String id) async {
    try {
      final response = await _apiService.getGroupMembers(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
