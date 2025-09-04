import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/main/logic/bottom_navigation_cubit.dart';
import '../../features/onboarding/logic/onboarding_cubit.dart';
import '../networking/api_service.dart';
import '../networking/dio_factory.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // dio & ApiService
  Dio dio = await DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  // onboarding
  getIt.registerFactory<OnboardingCubit>(() => OnboardingCubit());

  // bottom navigation bar
  getIt.registerFactory<BottomNavigationCubit>(() => BottomNavigationCubit());
}
