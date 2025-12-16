import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:restaurant_calorie/features/location_search/data/networking/mapbox_api_constants.dart';
import 'package:restaurant_calorie/features/profile/logic/localization_cubit.dart';
import 'package:restaurant_calorie/rc_app.dart';

import 'core/di/dependency_injection.dart';
import 'core/helpers/app_bloc_observer.dart';
import 'core/helpers/constants.dart';
import 'core/helpers/shared_pref_helper.dart';
import 'core/routing/app_router.dart';
import 'package:device_preview/device_preview.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await setupGetIt();
  await checkIsLaunchedBefore();
  await checkIsLoggedIn();
  await getLocale();
  Bloc.observer = AppBlocObserver();
  MapboxOptions.setAccessToken(
    kReleaseMode ? MapboxApiConstants.kMapboxApiKey : MapboxApiConstants.apiKey,
  );
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: currentLocale,
      child: BlocProvider(
        create: (context) => getIt<LocalizationCubit>(),
        child: DevicePreview(
          enabled: !kReleaseMode,
          builder: (context) => RCApp(appRouter: AppRouter()),
        ),
      ),
      // child: RCApp(appRouter: AppRouter()),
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

Future<void> getLocale() async {
  String languageCode = await SharedPrefHelper.getString(SharedPrefKeys.appLanguage);

  if (languageCode.isEmpty) {
    final deviceLocale = PlatformDispatcher.instance.locale;
    final supported = [const Locale('en'), const Locale('ar')];

    final mappedLocale = _getSupportedLocale(deviceLocale, supported);
    languageCode = mappedLocale.languageCode;

    await SharedPrefHelper.setData(SharedPrefKeys.appLanguage, languageCode);
  }

  currentLocale = Locale(languageCode);
}

Locale _getSupportedLocale(Locale deviceLocale, List<Locale> supportedLocales) {
  for (final locale in supportedLocales) {
    if (locale == deviceLocale) return locale;
  }
  for (final locale in supportedLocales) {
    if (locale.languageCode == deviceLocale.languageCode) return locale;
  }
  return supportedLocales.first;
}
