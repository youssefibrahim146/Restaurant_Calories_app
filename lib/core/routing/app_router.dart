import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/meals/logic/user_nearby_meals_cubit.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';
import 'package:restaurant_calorie/core/shared/review/logic/reviews_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_cubit.dart';
import 'package:restaurant_calorie/features/accept_friend_request/ui/accept_friend_request_screen.dart';
import 'package:restaurant_calorie/features/account_ownership/ui/account_ownership_screen.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_cubit.dart';
import 'package:restaurant_calorie/features/change_password/logic/change_password_cubit.dart';
import 'package:restaurant_calorie/features/chat/logic/chat_cubit.dart';
import 'package:restaurant_calorie/features/chat/ui/chat_screen.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/groups_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/my_stories_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/create_group_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/my_friends_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/selected_friends_cubit.dart';
import 'package:restaurant_calorie/features/delete_account/ui/delete_account_screen.dart';
import 'package:restaurant_calorie/features/edit_profile/ui/edit_profile_screen.dart';
import 'package:restaurant_calorie/features/filter_result/logic/filter_result_cubit.dart';
import 'package:restaurant_calorie/features/forget_password/logic/forgot_password_cubit.dart';
import 'package:restaurant_calorie/features/otp/ui/otp_screen.dart';
import 'package:restaurant_calorie/features/forget_password/ui/forget_password_screen.dart';
import 'package:restaurant_calorie/features/home/logic/address_cubit.dart';
import 'package:restaurant_calorie/features/home/ui/home_screen.dart';
import 'package:restaurant_calorie/features/liked_meals/ui/liked_meals_screen.dart';
import 'package:restaurant_calorie/features/login/logic/login_cubit.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';
import 'package:restaurant_calorie/features/meal_details/data/models/meal_details_arguments.dart';
import 'package:restaurant_calorie/features/meals/data/models/meals_arguments.dart';
import 'package:restaurant_calorie/features/nearby/ui/nearby_screen.dart';
import 'package:restaurant_calorie/features/nearby_result/data/nearby_result_arguments.dart';
import 'package:restaurant_calorie/features/nearby_result/logic/search_for_nearby_meals_cubit.dart';
import 'package:restaurant_calorie/features/nearby_result/ui/nearby_result_screen.dart';
import 'package:restaurant_calorie/features/onboarding/logic/onboarding_cubit.dart';
import 'package:restaurant_calorie/features/profile/logic/delete_user_cubit.dart';
import 'package:restaurant_calorie/features/reset_password/data/models/reset_password_arguments.dart';
import 'package:restaurant_calorie/features/reset_password/logic/reset_password_cubit.dart';
import 'package:restaurant_calorie/features/reset_password/ui/reset_password.dart';
import 'package:restaurant_calorie/features/restaurants/logic/restaurants_cubit.dart';
import 'package:restaurant_calorie/features/signup/logic/signup_cubit.dart';
import 'package:restaurant_calorie/features/signup/ui/signup_screen.dart';
import 'package:restaurant_calorie/features/story/ui/story_screen.dart';

import '../../features/add_new_friend/ui/add_new_friend_screen.dart';
import '../../features/change_password/ui/change_password_screen.dart';
import '../../features/community/ui/community_screen.dart';
import '../../features/create_group/ui/create_group_screen.dart';
import '../../features/edit_profile/logic/edit_profile_cubit.dart';
import '../../features/filter_result/ui/filter_result_screen.dart';
import '../../features/home/logic/ads_cubit.dart';
import '../../features/last_matched_meals/ui/last_matched_meals_screen.dart';
import '../../features/liked_restaurants/ui/liked_restaurants_screen.dart';
import '../../features/location_search/logic/location_search_cubit.dart';
import '../../features/location_search/ui/location_search_screen.dart';
import '../../features/login/ui/login_screen.dart';
import '../../features/main/ui/main_screens.dart';
import '../../features/match/logic/match_cubit.dart';
import '../../features/match/ui/match_screen.dart';
import '../../features/meal_details/ui/meal_details_screen.dart';
import '../../features/meals/ui/meals_screen.dart';
import '../../features/nearby/logic/nearby_cubit.dart';
import '../../features/notifications/ui/notifications_screen.dart';
import '../../features/onboarding/ui/onboarding_screen.dart';
import '../../features/profile/logic/logout_cubit.dart';
import '../../features/profile/ui/profile_screen.dart';
import '../../features/restaurant_details/ui/restaurant_details_screen.dart';
import '../../features/restaurants/ui/restaurants_screen.dart';
import '../../features/splash/ui/splash_screen.dart';
import '../../features/story/logic/story_cubit.dart';
import '../shared/meals/logic/meals_cubit.dart';
import '../shared/profile/logic/profile_cubit.dart';
import '../shared/restaurants/models/restaurant_type.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    // this arguments to be passed in any screen like this ( arguments as ClassName )
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute(
          builder: (context) =>
              BlocProvider.value(value: getIt<UserCubit>(), child: const SplashScreen()),
        );
      case Routes.onboardingScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<OnboardingCubit>(),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.loginScreen:
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (_, animation, __) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<BottomNavigationCubit>()),
              BlocProvider(create: (context) => getIt<LoginCubit>()),
              BlocProvider.value(value: getIt<ProfileCubit>()),
            ],
            child: LoginScreen(desiredIndex: arguments as int?),
          ),
          transitionsBuilder: (_, animation, __, child) {
            final tween = Tween(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOutCubic));
            return SlideTransition(position: animation.drive(tween), child: child);
          },
        );
      case Routes.signupScreen:
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (_, animation, __) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<BottomNavigationCubit>()),
              BlocProvider(create: (context) => getIt<SignupCubit>()),
            ],
            child: SignupScreen(desiredIndex: arguments as int?),
          ),
          transitionsBuilder: (_, animation, __, child) {
            final tween = Tween(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOutCubic));
            return SlideTransition(position: animation.drive(tween), child: child);
          },
        );
      case Routes.mainScreens:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<BottomNavigationCubit>()),
              BlocProvider(create: (context) => getIt<MealsCubit>()),
              BlocProvider(create: (context) => getIt<UserNearbyMealsCubit>()),
              BlocProvider(create: (context) => getIt<MatchCubit>()),
              BlocProvider(create: (context) => getIt<NearbyCubit>()),
              BlocProvider(create: (context) => getIt<AdsCubit>()),
              BlocProvider(create: (context) => getIt<LogoutCubit>()),
              BlocProvider(create: (context) => getIt<ConversationsCubit>()),
              BlocProvider(create: (context) => getIt<GroupsCubit>()),
              BlocProvider(create: (context) => getIt<StoriesCubit>()),
              BlocProvider(create: (context) => getIt<MyStoriesCubit>()),
              BlocProvider(create: (context) => getIt<DeleteUserCubit>()),
              BlocProvider(create: (context) => getIt<AddressCubit>()),
              BlocProvider.value(value: getIt<AllUsersCubit>()),
              BlocProvider.value(value: getIt<MyFriendsCubit>()),
              BlocProvider.value(value: getIt<UserCubit>()),
              BlocProvider.value(value: getIt<ProfileCubit>()),
              BlocProvider.value(value: getIt<WishlistCubit>()),
            ],
            child: MainScreens(
              screens: [
                const HomeScreen(),
                const MatchScreen(),
                const NearbyScreen(),
                const CommunityScreen(),
                const ProfileScreen(),
              ],
            ),
          ),
        );
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<ForgotPasswordCubit>(),
            child: const ForgetPasswordScreen(),
          ),
        );
      case Routes.otpScreen:
        return MaterialPageRoute(builder: (context) => OtpScreen(email: arguments as String));
      case Routes.resetPasswordScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<ResetPasswordCubit>(),
            child: ResetPassword(arguments: arguments as ResetPasswordArguments),
          ),
        );
      case Routes.restaurantsScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<RestaurantsCubit>()),
              BlocProvider.value(value: getIt<UserCubit>()),
            ],
            child: RestaurantsScreen(type: arguments as RestaurantType),
          ),
        );
      case Routes.restaurantDetailsScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<ReviewsCubit>()),
              BlocProvider.value(value: getIt<UserCubit>()),
              BlocProvider.value(value: getIt<WishlistCubit>()),
            ],
            child: RestaurantDetailsScreen(restaurant: arguments as Restaurant),
          ),
        );
      case Routes.mealsScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<UserCubit>()),
              BlocProvider.value(value: getIt<WishlistCubit>()),
            ],
            child: MealsScreen(mealsArguments: arguments as MealsArguments),
          ),
        );
      case Routes.mealDetailsScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [BlocProvider.value(value: getIt<UserCubit>())],
            child: MealDetailsScreen(arguments: arguments as MealDetailsArguments),
          ),
        );
      case Routes.notificationsScreen:
        return MaterialPageRoute(builder: (context) => NotificationsScreen());
      // case Routes.reviewsScreen:
      //   return MaterialPageRoute(
      //     builder: (context) => ReviewsScreen(arguments: arguments as ReviewsArguments),
      //   );
      // case Routes.submitReviewsScreen:
      //   return MaterialPageRoute(
      //     builder: (context) => BlocProvider(
      //       create: (context) => getIt<SubmitReviewCubit>(),
      //       child: SubmitReviewScreen(restaurantId: arguments as String),
      //     ),
      //   );
      case Routes.editProfileScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<EditProfileCubit>()),
              BlocProvider.value(value: getIt<ProfileCubit>()),
            ],
            child: EditProfileScreen(),
          ),
        );
      case Routes.likedRestaurantsScreen:
        return MaterialPageRoute(builder: (context) => LikedRestaurantsScreen());
      case Routes.likedMealsScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<UserCubit>()),
              BlocProvider.value(value: getIt<WishlistCubit>()),
            ],
            child: LikedMealsScreen(),
          ),
        );
      case Routes.lastMatchedMealsScreen:
        return MaterialPageRoute(builder: (context) => LastMatchedMealScreen());
      case Routes.changePasswordScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<ChangePasswordCubit>(),
            child: ChangePasswordScreen(),
          ),
        );
      // case Routes.chatScreen:
      //   return MaterialPageRoute(
      //     builder: (context) => BlocProvider(
      //       create: (context) => getIt<ChatCubit>(),
      //       child: ChatScreen(conversation: arguments as Conversation),
      //     ),
      //   );
      case Routes.filterResultScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => FilterResultCubit()),
              BlocProvider.value(value: getIt<WishlistCubit>()),
            ],
            child: FilterResultScreen(),
          ),
        );
      case Routes.locationSearchScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<LocationSearchCubit>()),
              BlocProvider.value(value: getIt<UserCubit>()),
            ],
            child: const LocationSearchScreen(),
          ),
        );
      case Routes.storyScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<StoryCubit>(),
            child: StoryScreen(user: arguments as UserStories),
          ),
        );
      // case Routes.addStoryScreen:
      //   return MaterialPageRoute(
      //     builder: (context) => BlocProvider(
      //       create: (context) => getIt<AddStoryCubit>(),
      //       child: const AddStoryScreen(),
      //     ),
      //   );
      case Routes.createGroupScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<SelectedFriendsCubit>()),
              BlocProvider(create: (context) => getIt<CreateGroupCubit>()),
            ],
            child: CreateGroupScreen(),
          ),
        );
      case Routes.addNewFriendScreen:
        return MaterialPageRoute(
          builder: (context) =>
              BlocProvider.value(value: getIt<AllUsersCubit>(), child: AddNewFriendScreen()),
        );
      case Routes.nearbyResultScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<SearchForNearbyMealsCubit>()),
              BlocProvider.value(value: getIt<UserCubit>()),
              BlocProvider.value(value: getIt<WishlistCubit>()),
            ],
            child: NearbyResultScreen(arguments: arguments as NearbyResultArguments),
          ),
        );
      case Routes.acceptFriendRequestScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<AcceptFriendCubit>(),
            child: AcceptFriendRequestScreen(),
          ),
        );
      case Routes.accountOwnershipScreen:
        return MaterialPageRoute(builder: (context) => const AccountOwnershipScreen());
      case Routes.deleteAccountScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<ProfileCubit>()),
              BlocProvider(create: (context) => getIt<DeleteUserCubit>()),
            ],
            child: const DeleteAccountScreen(),
          ),
        );
      default:
        return MaterialPageRoute(builder: (context) => unknownRoute(settings.name));
    }
  }

  Widget unknownRoute(String? route) {
    return Scaffold(body: Center(child: Text('No route defined for $route')));
  }
}
