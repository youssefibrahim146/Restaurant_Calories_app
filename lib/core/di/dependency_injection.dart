import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:restaurant_calorie/core/networking/socket_service.dart';
import 'package:restaurant_calorie/core/shared/friends/repo/friends_repo.dart';
import 'package:restaurant_calorie/core/shared/group/repo/groups_repo.dart';
import 'package:restaurant_calorie/core/shared/restaurants/repo/restaurants_repo.dart';
import 'package:restaurant_calorie/core/shared/review/logic/reviews_cubit.dart';
import 'package:restaurant_calorie/core/shared/review/repo/reviews_repo.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/repo/get_all_users_repo.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/repo/wishlist_repo.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_cubit.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_cubit.dart';
import 'package:restaurant_calorie/features/add_story/logic/add_story_cubit.dart';
import 'package:restaurant_calorie/features/change_password/logic/change_password_cubit.dart';
import 'package:restaurant_calorie/features/chat/data/repo/chat_repo.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_cubit.dart';
import 'package:restaurant_calorie/features/community/data/repo/conversation_repo.dart';
import 'package:restaurant_calorie/features/community/data/repo/stories_repo.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/groups_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/my_stories_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/create_group_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/my_friends_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/selected_friends_cubit.dart';
import 'package:restaurant_calorie/features/home/data/repo/ads_repo.dart';
import 'package:restaurant_calorie/features/home/logic/address_cubit.dart';
import 'package:restaurant_calorie/features/home/logic/ads_cubit.dart';
import 'package:restaurant_calorie/features/login/data/repo/login_repo.dart';
import 'package:restaurant_calorie/features/match/data/repo/match_repo.dart';
import 'package:restaurant_calorie/features/nearby_result/logic/search_for_nearby_meals_cubit.dart';
import 'package:restaurant_calorie/features/profile/data/repo/delete_user_repo.dart';
import 'package:restaurant_calorie/features/profile/logic/delete_user_cubit.dart';
import 'package:restaurant_calorie/features/profile/logic/localization_cubit.dart';
import 'package:restaurant_calorie/features/restaurants/logic/restaurants_cubit.dart';
import 'package:restaurant_calorie/features/submit_review/logic/submit_review_cubit.dart';

import '../shared/user/repo/edit_profile_repo.dart';
import '../../features/edit_profile/logic/edit_profile_cubit.dart';
import '../../features/filter_result/logic/filter_result_cubit.dart';
import '../../features/forget_password/data/repo/forgot_password_repo.dart';
import '../../features/forget_password/logic/forgot_password_cubit.dart';
import '../../features/location_search/data/networking/mapbox_api_service.dart';
import '../../features/location_search/data/repos/location_search_repo.dart';
import '../../features/location_search/logic/location_search_cubit.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/main/logic/bottom_navigation_cubit.dart';
import '../../features/match/logic/match_cubit.dart';
import '../../features/nearby/logic/nearby_cubit.dart';
import '../../features/onboarding/logic/onboarding_cubit.dart';
import '../../features/profile/logic/logout_cubit.dart';
import '../../features/reset_password/data/repo/reset_password_repo.dart';
import '../../features/reset_password/logic/reset_password_cubit.dart';
import '../../features/signup/data/repo/signup_repo.dart';
import '../../features/signup/logic/signup_cubit.dart';
import '../../features/story/logic/story_cubit.dart';
import '../networking/api_service.dart';
import '../networking/dio_factory.dart';
import '../shared/meals/logic/meals_cubit.dart';
import '../shared/meals/logic/user_nearby_meals_cubit.dart';
import '../shared/meals/repo/meals_repo.dart';
import '../shared/profile/logic/profile_cubit.dart';
import '../shared/profile/repo/profile_repo.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  getIt.registerLazySingleton<UserCubit>(() => UserCubit());
  // dio & ApiService
  Dio dio = await DioFactory.getDio(getIt<UserCubit>());
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));
  getIt.registerLazySingleton<MapboxApiService>(() => MapboxApiService(dio));
  getIt.registerLazySingleton<SocketService>(() => SocketService());

  // localization
  getIt.registerLazySingleton<LocalizationCubit>(() => LocalizationCubit());

  // user
  getIt.registerLazySingleton<GetAllUsersRepo>(() => GetAllUsersRepo(getIt<ApiService>()));

  // signup
  getIt.registerLazySingleton<SignupRepo>(() => SignupRepo(getIt<ApiService>()));
  getIt.registerFactory<SignupCubit>(() => SignupCubit(getIt<SignupRepo>()));

  // login
  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt<ApiService>()));
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(getIt<LoginRepo>(), getIt<UserCubit>(), getIt<ProfileCubit>()),
  );

  // forgot password
  getIt.registerLazySingleton<ForgotPasswordRepo>(() => ForgotPasswordRepo(getIt<ApiService>()));
  getIt.registerFactory<ForgotPasswordCubit>(
    () => ForgotPasswordCubit(getIt<ForgotPasswordRepo>()),
  );

  // reset password
  getIt.registerLazySingleton<ResetPasswordRepo>(() => ResetPasswordRepo(getIt<ApiService>()));
  getIt.registerFactory<ResetPasswordCubit>(() => ResetPasswordCubit(getIt<ResetPasswordRepo>()));

  // onboarding
  getIt.registerFactory<OnboardingCubit>(() => OnboardingCubit());

  // bottom navigation bar
  getIt.registerLazySingleton<BottomNavigationCubit>(() => BottomNavigationCubit());

  // match
  getIt.registerLazySingleton<MatchRepo>(() => MatchRepo(getIt<ApiService>()));
  getIt.registerFactory<MatchCubit>(() => MatchCubit(getIt<MatchRepo>(), getIt<UserCubit>()));

  // filter result
  getIt.registerFactory<FilterResultCubit>(() => FilterResultCubit());

  // nearby
  getIt.registerFactory<NearbyCubit>(() => NearbyCubit(getIt<UserCubit>()));

  // location search
  getIt.registerLazySingleton<LocationSearchRepo>(
    () => LocationSearchRepo(getIt<MapboxApiService>()),
  );
  getIt.registerFactory<LocationSearchCubit>(
    () => LocationSearchCubit(getIt<LocationSearchRepo>()),
  );

  // ad
  getIt.registerLazySingleton<AdsRepo>(() => AdsRepo(getIt<ApiService>()));
  getIt.registerFactory<AdsCubit>(() => AdsCubit(getIt<AdsRepo>()));

  // profile
  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(getIt<ApiService>()));
  getIt.registerLazySingleton<ProfileCubit>(
    () => ProfileCubit(getIt<ProfileRepo>(), getIt<UserCubit>()),
  );
  getIt.registerFactory<LogoutCubit>(
    () => LogoutCubit(
      getIt<UserCubit>(),
      getIt<ProfileCubit>(),
      getIt<WishlistCubit>(),
      getIt<StoriesCubit>(),
      getIt<ConversationsCubit>(),
    ),
  );

  // edit profile
  getIt.registerLazySingleton<EditProfileRepo>(() => EditProfileRepo(getIt<ApiService>()));
  getIt.registerFactory<EditProfileCubit>(
    () => EditProfileCubit(getIt<EditProfileRepo>(), getIt<ProfileCubit>(), getIt<UserCubit>()),
  );

  // meals
  getIt.registerLazySingleton<MealsRepo>(() => MealsRepo(getIt<ApiService>()));
  getIt.registerFactory<MealsCubit>(() => MealsCubit(getIt<MealsRepo>()));

  // nearby meals
  getIt.registerFactory<UserNearbyMealsCubit>(
    () => UserNearbyMealsCubit(getIt<MealsRepo>(), getIt<UserCubit>()),
  );
  getIt.registerFactory<SearchForNearbyMealsCubit>(
    () => SearchForNearbyMealsCubit(getIt<MealsRepo>()),
  );

  // restaurants
  getIt.registerLazySingleton<RestaurantsRepo>(() => RestaurantsRepo(getIt<ApiService>()));
  getIt.registerFactory<RestaurantsCubit>(() => RestaurantsCubit(getIt<RestaurantsRepo>()));

  // reviews
  getIt.registerLazySingleton<ReviewsRepo>(() => ReviewsRepo(getIt<ApiService>()));
  getIt.registerFactory<SubmitReviewCubit>(() => SubmitReviewCubit(getIt<ReviewsRepo>()));
  getIt.registerFactory<ReviewsCubit>(() => ReviewsCubit());

  // conversations
  getIt.registerLazySingleton<ConversationRepo>(() => ConversationRepo(getIt<ApiService>()));
  getIt.registerFactory<ConversationsCubit>(
    () => ConversationsCubit(getIt<ConversationRepo>(), getIt<SocketService>(), getIt<UserCubit>()),
  );

  // chats
  getIt.registerLazySingleton<ChatRepo>(() => ChatRepo(getIt<ApiService>()));
  getIt.registerFactory<ChatCubit>(
    () => ChatCubit(
      getIt<ChatRepo>(),
      getIt<GroupsRepo>(),
      getIt<SocketService>(),
      getIt<UserCubit>(),
    ),
  );

  // friends
  getIt.registerLazySingleton<FriendsRepo>(() => FriendsRepo(getIt<ApiService>()));
  getIt.registerFactory<AcceptFriendCubit>(
    () => AcceptFriendCubit(getIt<FriendsRepo>(), getIt<UserCubit>()),
  );
  getIt.registerFactory<AllUsersCubit>(
    () => AllUsersCubit(getIt<GetAllUsersRepo>(), getIt<FriendsRepo>()),
  );
  getIt.registerFactory<MyFriendsCubit>(
    () => MyFriendsCubit(getIt<FriendsRepo>(), getIt<UserCubit>()),
  );

  // create group
  getIt.registerFactory<SelectedFriendsCubit>(() => SelectedFriendsCubit());
  getIt.registerFactory<CreateGroupCubit>(() => CreateGroupCubit(getIt<GroupsRepo>()));

  // groups
  getIt.registerLazySingleton<GroupsRepo>(() => GroupsRepo(getIt<ApiService>()));
  getIt.registerFactory<GroupsCubit>(
    () => GroupsCubit(getIt<GroupsRepo>(), getIt<SocketService>(), getIt<UserCubit>()),
  );

  // stories
  getIt.registerLazySingleton<StoriesRepo>(() => StoriesRepo(getIt<ApiService>()));
  getIt.registerFactory<StoriesCubit>(() => StoriesCubit(getIt<StoriesRepo>(), getIt<UserCubit>()));
  getIt.registerFactory<MyStoriesCubit>(
    () => MyStoriesCubit(getIt<StoriesRepo>(), getIt<UserCubit>()),
  );
  getIt.registerFactory<StoryCubit>(() => StoryCubit());
  getIt.registerFactory<AddStoryCubit>(
    () => AddStoryCubit(getIt<StoriesRepo>(), getIt<UserCubit>()),
  );

  // change password
  getIt.registerFactory<ChangePasswordCubit>(
    () => ChangePasswordCubit(getIt<EditProfileRepo>(), getIt<UserCubit>()),
  );

  // wishlist
  getIt.registerLazySingleton<WishlistRepo>(() => WishlistRepo(getIt<ApiService>()));
  getIt.registerLazySingleton<WishlistCubit>(() => WishlistCubit(getIt<WishlistRepo>()));

  // delete user
  getIt.registerLazySingleton<DeleteUserRepo>(() => DeleteUserRepo(getIt<ApiService>()));
  getIt.registerFactory<DeleteUserCubit>(
    () => DeleteUserCubit(
      getIt<DeleteUserRepo>(),
      getIt<UserCubit>(),
      getIt<ProfileCubit>(),
      getIt<WishlistCubit>(),
    ),
  );

  // address
  getIt.registerFactory<AddressCubit>(() => AddressCubit(getIt<UserCubit>()));
}
