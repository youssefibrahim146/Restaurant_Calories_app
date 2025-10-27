import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';

import 'auth_interceptor.dart';

class DioFactory {
  /// private constructor as I don't want to allow creating an instance of this class
  DioFactory._();

  static Dio? dio;

  static Future<Dio> getDio(UserCubit userCubit) async {
    Duration timeOut = const Duration(seconds: 30);

    if (dio == null) {
      dio = Dio();
      dio!
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut;
      addDioInterceptor(userCubit);
      return dio!;
    } else {
      return dio!;
    }
  }

  static void addDioInterceptor(UserCubit userCubit) {
    dio?.interceptors.add(AuthInterceptor(userCubit));
    dio?.interceptors.add(
      PrettyDioLogger(
        error: true,
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
        responseBody: true,
      ),
    );
  }
}
