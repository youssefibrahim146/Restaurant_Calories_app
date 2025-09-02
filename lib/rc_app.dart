import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'core/helpers/constants.dart';

import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';

class RCApp extends StatelessWidget {
  final AppRouter appRouter;

  const RCApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splashScreen,
      // hasLaunchedBefore
      //     ? isLoggedInUser
      //           ? Routes.mainScreens
      //           : Routes.loginScreen
      //     : Routes.splashScreen,
      onGenerateRoute: appRouter.generateRoute,
      theme: ThemeData(
        primaryColor: ColorsManager.primary,
        scaffoldBackgroundColor: const Color(0xFFFBFBFB),
        appBarTheme: AppBarThemeData(
          backgroundColor: const Color(0xFFFBFBFB),
          elevation: 0,
          scrolledUnderElevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
        ),
      ),
    );
  }
}
