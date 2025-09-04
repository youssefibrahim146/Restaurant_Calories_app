import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/features/Notifications/ui/notifications_screen.dart';
import 'package:restaurant_calorie/features/coffe_shop/ui/coffe_shops_scraan.dart';
import 'package:restaurant_calorie/features/fast_food/ui/fast_food_screen.dart';
import 'package:restaurant_calorie/features/forget_password/ui/email_verification.dart';
import 'package:restaurant_calorie/features/forget_password/ui/forget_password_screen.dart';
import 'package:restaurant_calorie/features/forget_password/ui/password_reset_done.dart';
import 'package:restaurant_calorie/features/forget_password/ui/reset_password.dart';
import 'package:restaurant_calorie/features/home/ui/home_screen.dart';
import 'package:restaurant_calorie/features/notifications/ui/notification2_screen.dart';
import 'package:restaurant_calorie/features/onboarding/logic/onboarding_cubit.dart';
import 'package:restaurant_calorie/features/restaurant/ui/restaurant_screen.dart';
import 'package:restaurant_calorie/features/review/ui/review_screen.dart';
import 'package:restaurant_calorie/features/review/ui/review_submit_screen.dart';
import 'package:restaurant_calorie/features/signup/ui/signup_screen.dart';

import '../../features/login/ui/login_screen.dart';
import '../../features/onboarding/ui/onboarding_screen.dart';
import '../../features/splash/ui/splash_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    // this arguments to be passed in any screen like this ( arguments as ClassName )
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute(builder: (context) => const SplashScreen());
      case Routes.onboardingScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<OnboardingCubit>(),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (context) => const LoginScreen());
      case Routes.signupScreen:
        return MaterialPageRoute(builder: (context) => const SignupScreen());
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (context) => const HomeScreen());
      case Routes.forgetpassword:
        return MaterialPageRoute(
          builder: (context) => const ForgetPasswordScreen(),
        );
      case Routes.emailVerification:
        return MaterialPageRoute(builder: (context) => EmailVerification());
      case Routes.resetPassword:
        return MaterialPageRoute(builder: (context) => ResetPassword());
      case Routes.resetPasswordDone:
        return MaterialPageRoute(builder: (context) => PasswordResetDone());
      case Routes.fastFood:
        return MaterialPageRoute(builder: (context) => FastFoodScreen());
      case Routes.coffeShops:
        return MaterialPageRoute(builder: (context) => CoffeShopsScraan());
      case Routes.restaurant:
        return MaterialPageRoute(builder: (context) => RestaurantScreen());
      case Routes.notifications:
        return MaterialPageRoute(builder: (context) => NotificationsScreen());
      case Routes.notifications2:
        return MaterialPageRoute(builder: (context) => Notification2Screen());
      case Routes.review:
        return MaterialPageRoute(builder: (context) => ReviewScreen());
      case Routes.review2:
        return MaterialPageRoute(builder: (context) => ReviewSubmitScreen());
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
