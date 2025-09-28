import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/group/models/create_group_response.dart';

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

  Future<ApiResult<JoinGroupResponse>> joinGroup(JoinGroupRequest body) async {
    try {
      final response = await _apiService.joinGroup(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
