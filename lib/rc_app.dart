import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/features/profile/logic/localization_cubit.dart';

import 'core/routing/app_navigator.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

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

    return BlocBuilder<LocalizationCubit, Locale>(
      builder: (context, locale) {
        return MaterialApp(
          navigatorObservers: [routeObserver],
          navigatorKey: AppNavigator.navigatorKey,
          debugShowCheckedModeBanner: false,
          initialRoute: Routes.splashScreen,
          onGenerateRoute: appRouter.generateRoute,
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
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
      },
    );
  }
}