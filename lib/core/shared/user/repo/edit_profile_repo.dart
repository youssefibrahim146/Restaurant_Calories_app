import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/profile/models/profile_response.dart';
import 'package:restaurant_calorie/core/shared/user/models/update_user_response.dart';

import '../../../networking/api_error_handler.dart';
import '../../../networking/api_service.dart';
import '../../../../features/edit_profile/data/models/update_profile_request.dart';
import '../models/update_user_request.dart';

class EditProfileRepo {
  final ApiService _apiService;

  EditProfileRepo(this._apiService);

  Future<ApiResult<UpdateUserResponse>> updateUser(UpdateUserRequest body, String id) async {
    try {
      final response = await _apiService.updateUser(body, id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<ProfileResponse>> updateProfile(UpdateProfileRequest body) async {
    try {
      final response = await _apiService.updateProfile(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
