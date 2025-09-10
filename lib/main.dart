import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/rc_app.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'core/di/dependency_injection.dart';
import 'core/helpers/app_bloc_observer.dart';
import 'core/helpers/constants.dart';
import 'core/helpers/shared_pref_helper.dart';
import 'core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupGetIt();
  await checkIsLaunchedBefore();
  await checkIsLoggedIn();
  Bloc.observer = AppBlocObserver();
  runApp(RCApp(appRouter: AppRouter()));
}

Future<void> checkIsLaunchedBefore() async {
  bool isLaunchedBefore = await SharedPrefHelper.getBool(
    SharedPrefKeys.hasLaunchedBefore,
  );
  hasLaunchedBefore = isLaunchedBefore;
}

Future<void> checkIsLoggedIn() async {
  String token = await SharedPrefHelper.getString(SharedPrefKeys.token);
  if (token.isNotEmpty && !JwtDecoder.isExpired(token)) {
    isLoggedInUser = true;
  }
}
