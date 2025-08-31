import 'package:flutter/material.dart';
import 'core/helpers/constants.dart';

import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';

class RCApp extends StatelessWidget {
  final AppRouter appRouter;

  const RCApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // hasLaunchedBefore
      //     ? isLoggedInUser
      //           ? Routes.mainScreens
      //           : Routes.loginScreen
      //     : Routes.onBoardingScreen,
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
