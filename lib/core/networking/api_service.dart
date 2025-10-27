import 'package:dio/dio.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meals_response.dart';
import 'package:restaurant_calorie/core/shared/review/models/reviews_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/friends_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/get_all_users_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/respond_to_friend_request_body.dart';
import 'package:restaurant_calorie/core/shared/friends/models/respond_to_friend_request_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/send_friend_request_body.dart';
import 'package:restaurant_calorie/core/shared/friends/models/send_friend_request_response.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/add_to_wishlist_request.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/add_to_wishlist_response.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/wishlist_response.dart';
import 'package:restaurant_calorie/features/chat/data/models/get_conversation_messages_response.dart';
import 'package:restaurant_calorie/features/community/data/models/create_story_request.dart';
import 'package:restaurant_calorie/features/community/data/models/create_story_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_request.dart';
import 'package:restaurant_calorie/features/chat/data/models/send_message_response.dart';
import 'package:restaurant_calorie/core/shared/group/models/get_groups_response.dart';
import 'package:restaurant_calorie/core/shared/group/models/join_group_request.dart';
import 'package:restaurant_calorie/core/shared/group/models/join_group_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_converstaion_by_users_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_group_members_response.dart';
import 'package:restaurant_calorie/features/community/data/models/get_stories_by_user_response.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_request.dart';
import 'package:restaurant_calorie/features/community/data/models/start_conversation_response.dart';
import 'package:restaurant_calorie/core/shared/group/models/create_group_request.dart';
import 'package:restaurant_calorie/core/shared/group/models/create_group_response.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';
import 'package:restaurant_calorie/core/shared/user/models/update_user_response.dart';
import 'package:restaurant_calorie/features/submit_review/data/models/submit_review_request.dart';
import 'package:restaurant_calorie/features/submit_review/data/models/submit_review_response.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/edit_profile/data/models/update_profile_request.dart';
import '../shared/user/models/update_user_request.dart';
import '../../features/forget_password/data/models/forgot_password_request_body.dart';
import '../../features/forget_password/data/models/forgot_password_response.dart';
import '../../features/home/data/models/ads_response.dart';
import '../../features/reset_password/data/models/reset_password_request_body.dart';
import '../../features/reset_password/data/models/reset_password_response.dart';
import '../../features/login/data/models/login_request_body.dart';
import '../../features/login/data/models/login_response.dart';
import '../../features/signup/data/models/signup_request_body.dart';
import '../../features/signup/data/models/signup_response.dart';
import '../shared/profile/models/create_profile_request_body.dart';
import '../shared/profile/models/profile_response.dart';
import '../shared/restaurants/models/restaurant_response.dart';
import '../shared/restaurants/models/restaurants_response.dart';
import 'api_constants.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.register)
  Future<SignupResponse> register(@Body() SignupRequestBody body);

  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequestBody body);

  @POST(ApiConstants.forgotPassword)
  Future<ForgotPasswordResponse> forgotPassword(@Body() ForgotPasswordRequestBody body);

  @POST(ApiConstants.resetPassword)
  Future<ResetPasswordResponse> resetPassword(@Body() ResetPasswordRequestBody body);

  @PUT('${ApiConstants.auth}/{id}')
  @Extra({"requiresAuth": true})
  Future<UpdateUserResponse> updateUser(@Body() UpdateUserRequest body, @Path('id') String id);

  @DELETE('${ApiConstants.auth}/{id}')
  @Extra({"requiresAuth": true})
  Future<void> deleteUser(@Path('id') String id);

  @GET(ApiConstants.auth)
  @Extra({"requiresAuth": true})
  Future<GetAllUsersResponse> getAllUsers();

  @GET(ApiConstants.ads)
  Future<AdsResponse> getAds();

  @POST(ApiConstants.profile)
  @Extra({"requiresAuth": true})
  Future<ProfileResponse> createProfile(@Body() CreateProfileRequestBody body);

  @GET(ApiConstants.profile)
  @Extra({"requiresAuth": true})
  Future<ProfileResponse> getProfile();

  @PUT(ApiConstants.profile)
  @Extra({"requiresAuth": true})
  Future<ProfileResponse> updateProfile(@Body() UpdateProfileRequest body);

  @GET(ApiConstants.meals)
  Future<MealsResponse> getMeals();

  @GET(ApiConstants.nearbyMeals)
  Future<MealsResponse> getNearbyMeals(
    @Query('lat') double latitude,
    @Query('lon') double longitude,
    @Query('maxDistance') double? maxDistance,
  );

  @GET('${ApiConstants.restaurants}/{id}')
  @Extra({"requiresAuth": true})
  Future<RestaurantResponse> getRestaurantById(@Path('id') String id);

  @GET('${ApiConstants.restaurantsByType}/{type}')
  Future<RestaurantsResponse> getRestaurantsByType(@Path('type') String type);

  @POST(ApiConstants.review)
  @Extra({"requiresAuth": true})
  Future<SubmitReviewResponse> submitReview(@Body() SubmitReviewRequest body);

  @GET('${ApiConstants.reviewsForRestaurant}/{id}')
  Future<ReviewsResponse> getReviewsForRestaurant(@Path('id') String id);

  @DELETE('${ApiConstants.review}/{id}')
  @Extra({"requiresAuth": true})
  Future<void> deleteReview(@Path('id') String id);

  @POST(ApiConstants.chat)
  @Extra({"requiresAuth": true})
  Future<StartConversationResponse> startConversation(@Body() StartConversationRequest body);

  @GET(ApiConstants.chat)
  @Extra({"requiresAuth": true})
  Future<GetConversationsResponse> getConversations();

  @GET('${ApiConstants.chat}/{id}')
  @Extra({"requiresAuth": true})
  Future<GetConversationByUsersResponse> getConversationByUsers(@Path('id') String id);

  @POST('${ApiConstants.chat}/{id}/${ApiConstants.messages}')
  @Extra({"requiresAuth": true})
  Future<SendMessageResponse> sendMessage(@Body() SendMessageRequest body, @Path('id') String id);

  @GET('${ApiConstants.chat}/{id}/${ApiConstants.messages}')
  @Extra({"requiresAuth": true})
  Future<GetConversationMessagesResponse> getMessages(@Path('id') String id);

  @POST(ApiConstants.sendFriendRequest)
  @Extra({"requiresAuth": true})
  Future<SendFriendRequestResponse> sendFriendRequest(@Body() SendFriendRequestBody body);

  @PUT(ApiConstants.respondToFriendRequest)
  @Extra({"requiresAuth": true})
  Future<RespondToFriendRequestResponse> respondToFriendRequest(
    @Body() RespondToFriendRequestBody body,
  );

  @GET(ApiConstants.pendingRequests)
  @Extra({"requiresAuth": true})
  Future<FriendsResponse> getPendingRequests();

  @GET(ApiConstants.friends)
  @Extra({"requiresAuth": true})
  Future<FriendsResponse> getFriends();

  @POST(ApiConstants.group)
  @Extra({"requiresAuth": true})
  Future<CreateGroupResponse> createGroup(@Body() CreateGroupRequest body);

  @GET(ApiConstants.group)
  @Extra({"requiresAuth": true})
  Future<GetGroupsResponse> getGroups();

  @GET(ApiConstants.myGroups)
  @Extra({"requiresAuth": true})
  Future<GetGroupsResponse> getMyGroups();

  @POST(ApiConstants.joinGroup)
  @Extra({"requiresAuth": true})
  Future<JoinGroupResponse> joinGroup(@Body() JoinGroupRequest body);

  @POST(ApiConstants.sendGroupMessage)
  @Extra({"requiresAuth": true})
  Future<SendMessageResponse> sendGroupMessage(@Body() SendMessageRequest body);

  @GET('${ApiConstants.group}/{id}/${ApiConstants.messages}')
  @Extra({"requiresAuth": true})
  Future<GetConversationMessagesResponse> getGroupMessages(@Path('id') String id);

  @GET('${ApiConstants.groupMembersByGroup}/{id}')
  @Extra({"requiresAuth": true})
  Future<GetGroupMembersResponse> getGroupMembers(@Path('id') String id);

  @POST(ApiConstants.story)
  @MultiPart()
  // @Extra({"requiresAuth": true})
  Future<CreateStoryResponse> createStory(
    @Part(name: 'content') String content,
    @Part(name: 'userId') String userId,
    @Part(name: 'expiresAt') String expiresAt,
    @Part(name: 'image') MultipartFile image,
  );

  @GET(ApiConstants.story)
  @Extra({"requiresAuth": true})
  Future<StoriesResponse> getStories();

  @GET(ApiConstants.friendsStories)
  @Extra({"requiresAuth": true})
  Future<StoriesResponse> getFriendsStories();

  @GET('${ApiConstants.story}/user/{id}')
  @Extra({"requiresAuth": true})
  Future<GetStoriesByUserResponse> getStoriesByUser(@Path('id') String id);

  @GET(ApiConstants.filterMeals)
  Future<MealsResponse> filterMeals({
    @Query("mealType") required String mealType,
    @Query("minCalories") required int minCalories,
    @Query("maxCalories") required int maxCalories,
    @Query("restaurantName") required String? restaurantName,
    @Query("dietaryPreferences") required String dietaryPreferences,
    @Query("lat") required double? lat,
    @Query("lon") required double? lon,
    @Query("maxDistance") required int? maxDistance,
  });

  @POST(ApiConstants.wishlist)
  @Extra({"requiresAuth": true})
  Future<AddToWishlistResponse> addToWishlist(@Body() AddToWishlistRequest body);

  @GET(ApiConstants.wishlist)
  @Extra({"requiresAuth": true})
  Future<WishlistResponse> getWishlist();

  @DELETE("${ApiConstants.wishlist}/{id}")
  @Extra({"requiresAuth": true})
  Future<void> deleteFromWishlist(@Path('id') String id);
}
