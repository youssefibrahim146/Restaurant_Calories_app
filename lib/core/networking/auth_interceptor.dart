import 'package:dio/dio.dart';
import 'package:restaurant_calorie/core/helpers/shared_pref_helper.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';

import '../helpers/constants.dart';
import '../routing/app_navigator.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final requiresAuth = options.extra["requiresAuth"] ?? false;

    if (requiresAuth) {
      final token = await SharedPrefHelper.getString(SharedPrefKeys.token);
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await SharedPrefHelper.removeData(SharedPrefKeys.token);

      AppNavigator.navigatorKey.currentState?.pushNamedAndRemoveUntil(
        Routes.loginScreen,
        (route) => false,
      );
    }
    super.onError(err, handler);
  }
}
