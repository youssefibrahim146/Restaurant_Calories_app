import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/shared_pref_helper.dart';

class LocalizationCubit extends Cubit<Locale> {
  LocalizationCubit() : super(const Locale('en')) {
    _loadSavedLocale();
  }

  Future<void> _loadSavedLocale() async {
    String languageCode = await SharedPrefHelper.getString(SharedPrefKeys.appLanguage);
    if (languageCode != "en" && languageCode != "ar") {
      languageCode = "en";
    }
    currentLocale = Locale(languageCode);
    emit(currentLocale);
  }

  Future<void> changeLanguage(String languageCode, BuildContext context) async {
    if (languageCode != "en" && languageCode != "ar") {
      languageCode = "en";
    }

    await SharedPrefHelper.setData(SharedPrefKeys.appLanguage, languageCode);

    currentLocale = Locale(languageCode);

    await context.setLocale(currentLocale);

    emit(currentLocale);
  }
}