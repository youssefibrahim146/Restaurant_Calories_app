import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/features/onboarding/logic/onboarding_cubit.dart';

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
      default:
        return MaterialPageRoute(
          builder: (context) => unknownRoute(settings.name),
        );
    }
  }

  Widget unknownRoute(String? route) {
    return Scaffold(
      body: Center(
        child: Text(
          'No route defined for $route',
          // style: TextStyles.font18DarkBlueSemiBold,
        ),
      ),
    );
  }
}
