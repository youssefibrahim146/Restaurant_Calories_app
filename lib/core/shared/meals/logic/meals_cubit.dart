import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

import '../repo/meals_repo.dart';
import 'meals_state.dart';

class MealsCubit extends Cubit<MealsState> {
  final MealsRepo _repo;

  MealsCubit(this._repo) : super(MealsState.initial());

  List<Meal>? meals;

  void getMeals() async {
    if (meals != null) {
      emit(MealsState.success(meals!));
      return;
    }

    emit(MealsState.loading());
    final response = await _repo.getMeals();
    response.when(
      success: (data) {
        meals = data.mealsData;
        emit(MealsState.success(data.mealsData!));
      },
      failure: (error) => emit(MealsState.error(error.message!)),
    );
  }
}
