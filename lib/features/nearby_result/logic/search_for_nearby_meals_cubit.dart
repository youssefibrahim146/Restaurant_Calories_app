import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/meals/repo/meals_repo.dart';

import 'search_for_nearby_meals_state.dart';

class SearchForNearbyMealsCubit extends Cubit<SearchForNearbyMealsState> {
  final MealsRepo _repo;

  SearchForNearbyMealsCubit(this._repo) : super(SearchForNearbyMealsState.initial());

  void searchForNearbyMeals(double? latitude, double? longitude, {double? maxDistance = 10}) async {
    if (latitude == null || longitude == null) {
      emit(SearchForNearbyMealsState.error(AppStrings.locationNotFound));
      return;
    }

    emit(SearchForNearbyMealsState.loading());
    final response = await _repo.getNearbyMeals(latitude, longitude, maxDistance);
    response.when(
      success: (data) {
        emit(SearchForNearbyMealsState.success(data.mealsData!));
      },
      failure: (error) => emit(SearchForNearbyMealsState.error(error.message!)),
    );
  }
}
