import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';

import '../data/repos/location_search_repo.dart';
import 'location_search_state.dart';

class LocationSearchCubit extends Cubit<LocationSearchState> {
  final LocationSearchRepo _locationSearchRepo;

  LocationSearchCubit(this._locationSearchRepo) : super(const LocationSearchState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController queryController = TextEditingController();

  void _searchPlaces(BuildContext context) async {
    emit(const LocationSearchState.loading());
    final locale = Localizations.localeOf(context);
    final langCode = locale.languageCode;
    final result = await _locationSearchRepo.searchPlaces(queryController.text, langCode);
    result.when(
      success: (data) {
        emit(LocationSearchState.success(data.features));
      },
      failure: (error) => emit(LocationSearchState.error(error.message!)),
    );
  }

  void validateThenSearch(BuildContext context) {
    if (formKey.currentState!.validate()) {
      _searchPlaces(context);
    }
  }

  @override
  Future<void> close() async {
    formKey.currentState?.dispose();
    queryController.dispose();
    await super.close();
  }
}
