import 'package:dio/dio.dart';
import 'package:restaurant_calorie/core/helpers/shared_pref_helper.dart';

import '../helpers/constants.dart';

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
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // TODO: implement onError
    super.onError(err, handler);
  }
}
