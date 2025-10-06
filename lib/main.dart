import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:restaurant_calorie/rc_app.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'core/di/dependency_injection.dart';
import 'core/helpers/app_bloc_observer.dart';
import 'core/helpers/constants.dart';
import 'core/helpers/shared_pref_helper.dart';
import 'core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await setupGetIt();
  await checkIsLaunchedBefore();
  await checkIsLoggedIn();
  Bloc.observer = AppBlocObserver();
  String ACCESS_TOKEN =
      'pk.eyJ1Ijoia2hhbGVkMTEzIiwiYSI6ImNtZmVjZDBpNzA1bzYya3Nnemtta3UwYTEifQ.aleOff3dYFmmUxq8qZf2xA';
  MapboxOptions.setAccessToken(ACCESS_TOKEN);
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      // startLocale: PlatformDispatcher.instance.locale,
      child: RCApp(appRouter: AppRouter()),
    ),
  );
}

Future<void> checkIsLaunchedBefore() async {
  bool isLaunchedBefore = await SharedPrefHelper.getBool(SharedPrefKeys.hasLaunchedBefore);
  hasLaunchedBefore = isLaunchedBefore;
}

Future<void> checkIsLoggedIn() async {
  String token = await SharedPrefHelper.getString(SharedPrefKeys.token);
  if (token.isNotEmpty && !JwtDecoder.isExpired(token)) {
    isLoggedInUser = true;
  }
}
