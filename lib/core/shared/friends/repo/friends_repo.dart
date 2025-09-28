import 'package:restaurant_calorie/core/networking/api_error_handler.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/api_service.dart';
import 'package:restaurant_calorie/core/shared/friends/models/friends_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/respond_to_friend_request_body.dart';
import 'package:restaurant_calorie/core/shared/friends/models/respond_to_friend_request_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/send_friend_request_body.dart';
import 'package:restaurant_calorie/core/shared/friends/models/send_friend_request_response.dart';

class FriendsRepo {
  final ApiService _apiService;

  FriendsRepo(this._apiService);

  Future<ApiResult<SendFriendRequestResponse>> sendFriendRequest(SendFriendRequestBody body) async {
    try {
      final response = await _apiService.sendFriendRequest(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<RespondToFriendRequestResponse>> acceptFriendRequest(
    RespondToFriendRequestBody body,
  ) async {
    try {
      final response = await _apiService.respondToFriendRequest(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<FriendsResponse>> getFriendRequests() async {
    try {
      final response = await _apiService.getPendingRequests();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<FriendsResponse>> getFriends() async {
    try {
      final response = await _apiService.getFriends();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
