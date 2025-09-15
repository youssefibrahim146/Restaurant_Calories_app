import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/chat/ui/chat_screen.dart';
import 'package:restaurant_calorie/features/create_group_new_frinds/ui/friend_screen.dart';
import 'package:restaurant_calorie/features/create_group_new_frinds/ui/widgets/app_bar_config.dart';
import 'package:restaurant_calorie/features/filter_result/logic/filter_result_cubit.dart';
import 'package:restaurant_calorie/features/forget_password/logic/forgot_password_cubit.dart';
import 'package:restaurant_calorie/features/forget_password/ui/email_verification.dart';
import 'package:restaurant_calorie/features/forget_password/ui/forget_password_screen.dart';
import 'package:restaurant_calorie/features/reset_password/logic/reset_password_cubit.dart';
import 'package:restaurant_calorie/features/reset_password/ui/reset_password.dart';
import 'package:restaurant_calorie/features/home/ui/home_screen.dart';
import 'package:restaurant_calorie/features/login/logic/login_cubit.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';
import 'package:restaurant_calorie/features/nearby/ui/nearby_screen.dart';
import 'package:restaurant_calorie/features/onboarding/logic/onboarding_cubit.dart';
import 'package:restaurant_calorie/features/edit_profile/ui/edit_profile_screen.dart';
import 'package:restaurant_calorie/features/liked_meals/ui/liked_meals_screen.dart';
import 'package:restaurant_calorie/features/signup/logic/signup_cubit.dart';
import 'package:restaurant_calorie/features/signup/ui/signup_screen.dart';
import 'package:restaurant_calorie/features/story/ui/story_screen.dart';
import '../../features/change_password/ui/change_password_screen.dart';
import '../../features/community/ui/community_screen.dart';
import '../../features/edit_profile/logic/edit_profile_cubit.dart';
import '../../features/home/logic/ads_cubit.dart';
import '../../features/last_matched_meals/ui/last_matched_meals_screen.dart';
import '../../features/liked_restaurants/ui/liked_restaurants_screen.dart';
import '../../features/filter_result/ui/filter_result_screen.dart';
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
import '../../features/reviews/ui/reviews_screen.dart';
import '../../features/splash/ui/splash_screen.dart';
import '../../features/story/logic/story_cubit.dart';
import '../../features/submit_review/ui/submit_review_screen.dart';
import '../../mock_data/chat.dart';
import '../../mock_data/meal.dart';
import '../../mock_data/restaurant.dart';
import '../../mock_data/story.dart';
import '../shared/profile/logic/profile_cubit.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    // this arguments to be passed in any screen like this ( arguments as ClassName )
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: getIt<UserCubit>(),
            child: const SplashScreen(),
          ),
        );
      case Routes.onboardingScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<OnboardingCubit>(),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<LoginCubit>()),
              BlocProvider.value(value: getIt<ProfileCubit>()),
            ],
            child: const LoginScreen(),
          ),
        );
      case Routes.signupScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<SignupCubit>(),
            child: const SignupScreen(),
          ),
        );
      case Routes.mainScreens:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<BottomNavigationCubit>()),
              BlocProvider(create: (context) => getIt<MatchCubit>()),
              BlocProvider(create: (context) => getIt<NearbyCubit>()),
              BlocProvider(create: (context) => getIt<AdsCubit>()),
              BlocProvider(create: (context) => getIt<LogoutCubit>()),
              BlocProvider.value(value: getIt<UserCubit>()),
              BlocProvider.value(value: getIt<ProfileCubit>()),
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
      case Routes.emailVerificationScreen:
        return MaterialPageRoute(builder: (context) => EmailVerification());
      case Routes.resetPasswordScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<ResetPasswordCubit>(),
            child: ResetPassword(token: arguments as String),
          ),
        );
      case Routes.restaurantsScreen:
        return MaterialPageRoute(
          builder: (context) =>
              RestaurantsScreen(type: arguments as RestaurantType),
        );
      case Routes.restaurantDetailsScreen:
        return MaterialPageRoute(
          builder: (context) =>
              RestaurantDetailsScreen(restaurant: arguments as Restaurant),
        );
      case Routes.mealsScreen:
        return MaterialPageRoute(
          builder: (context) => MealsScreen(
            meals: arguments as (List<Meal>, String, RestaurantType?),
          ),
        );
      case Routes.mealDetailsScreen:
        return MaterialPageRoute(
          builder: (context) => MealDetailsScreen(meal: arguments as Meal),
        );
      case Routes.notificationsScreen:
        return MaterialPageRoute(builder: (context) => NotificationsScreen());
      case Routes.reviewsScreen:
        return MaterialPageRoute(builder: (context) => ReviewsScreen());
      case Routes.submitReviewsScreen:
        return MaterialPageRoute(builder: (context) => SubmitReviewScreen());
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
        return MaterialPageRoute(
          builder: (context) => LikedRestaurantsScreen(),
        );
      case Routes.likedMealsScreen:
        return MaterialPageRoute(builder: (context) => LikedMealsScreen());
      case Routes.lastMatchedMealsScreen:
        return MaterialPageRoute(builder: (context) => LastMatchedMealScreen());
      case Routes.changePasswordScreen:
        return MaterialPageRoute(builder: (context) => ChangePasswordScreen());
      case Routes.createGroup:
        return MaterialPageRoute(
          builder: (context) => FriendScreen(
            title: "Create Group",
            buttonText: "Create Group",
            showGroupName: true,
            isGroupMode: true,
            appBarConfig: mockAppBars[0],
          ),
        );
      case Routes.newFriends:
        return MaterialPageRoute(
          builder: (context) => FriendScreen(
            title: "Add New Friend",
            buttonText: "Add Friend",
            showGroupName: false,
            isGroupMode: false,
            appBarConfig: mockAppBars[1],
          ),
        );
      case Routes.chatScreen:
        return MaterialPageRoute(
          builder: (context) => ChatScreen(chat: arguments as Chat),
        );
      case Routes.filterResultScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => FilterResultCubit(),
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
            child: StoryScreen(story: arguments as Story),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => unknownRoute(settings.name),
        );
    }
  }

  Widget unknownRoute(String? route) {
    return Scaffold(body: Center(child: Text('No route defined for $route')));
  }
}
