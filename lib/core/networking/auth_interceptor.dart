import 'package:dio/dio.dart';
import 'package:restaurant_calorie/core/helpers/shared_pref_helper.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';

import '../helpers/constants.dart';
import '../routing/app_navigator.dart';

class AuthInterceptor extends Interceptor {
  final UserCubit _userCubit;

  AuthInterceptor(this._userCubit);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final requiresAuth = options.extra["requiresAuth"] ?? false;

    if (requiresAuth) {
      final token = await _userCubit.getUserToken();
      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await _userCubit.deleteUserToken();

      // AppNavigator.navigatorKey.currentState?.pushNamedAndRemoveUntil(
      //   Routes.loginScreen,
      //   (route) => false,
      // );
      AppNavigator.navigatorKey.currentState?.pushNamed(Routes.loginScreen);
    }
    super.onError(err, handler);
  }
}
