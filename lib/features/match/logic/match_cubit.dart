import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';

import '../data/repo/match_repo.dart';
import 'match_state.dart';

class MatchCubit extends Cubit<MatchState> {
  final MatchRepo _repo;
  final UserCubit _userCubit;

  MatchCubit(this._repo, this._userCubit)
    : super(
        MatchState(
          mealTypes: [AppStrings.lunch],
          customizations: [],
          calories: const RangeValues(0, 5000),
          price: const RangeValues(0, 1000),
        ),
      ) {
    minCaloriesController.addListener(onCaloriesTextChanged);
    maxCaloriesController.addListener(onCaloriesTextChanged);
    minPriceController.addListener(onPriceTextChanged);
    maxPriceController.addListener(onPriceTextChanged);
  }

  final TextEditingController minCaloriesController = TextEditingController(text: '0');
  final TextEditingController maxCaloriesController = TextEditingController(text: '5000');

  final TextEditingController minPriceController = TextEditingController(text: '0');
  final TextEditingController maxPriceController = TextEditingController(text: '1000');

  final TextEditingController restaurantNameController = TextEditingController();

  void toggleMealType(String selected) {
    emit(state.copyWith(mealTypes: [selected]));
  }

  void toggleCustomization(String selected) {
    final updated = state.customizations.contains(selected)
        ? state.customizations.where((c) => c != selected).toList()
        : [...state.customizations, selected];

    emit(state.copyWith(customizations: updated));
  }

  void updateCalories(RangeValues newValues) {
    minCaloriesController.text = "${newValues.start.toInt()}";
    maxCaloriesController.text = "${newValues.end.toInt()}";
    emit(state.copyWith(calories: newValues));
  }

  void onCaloriesTextChanged() {
    final min = double.tryParse(minCaloriesController.text) ?? 0;
    final max = double.tryParse(maxCaloriesController.text) ?? 5000;

    if (min <= max) {
      emit(state.copyWith(calories: RangeValues(min, max)));
    }
  }

  void updatePrice(RangeValues newValues) {
    minPriceController.text = "${newValues.start.toInt()}";
    maxPriceController.text = "${newValues.end.toInt()}";
    emit(state.copyWith(price: newValues));
  }

  void onPriceTextChanged() {
    final min = double.tryParse(minPriceController.text) ?? 0;
    final max = double.tryParse(maxPriceController.text) ?? 1000;

    if (min <= max) {
      emit(state.copyWith(price: RangeValues(min, max)));
    }
  }

  void filterMeals() async {
    emit(state.copyWith(isLoading: true));
    final lat = _userCubit.currentLng;
    final lon = _userCubit.currentLat;
    final result = await _repo.filterMeals(
      mealType: state.mealTypes.first,
      minCalories: state.calories.start.toInt(),
      maxCalories: state.calories.end.toInt(),
      restaurantName: restaurantNameController.text.isEmpty ? null : restaurantNameController.text,
      dietaryPreferences: state.customizations.join(','),
      lat: lat,
      lon: lon,
      maxDistance: lat == null || lon == null ? null : 15,
    );

    result.when(
      success: (meals) {
        emit(state.copyWith(isLoading: false, meals: meals.mealsData, error: null));
      },
      failure: (error) {
        emit(state.copyWith(isLoading: false, error: error.message!));
      },
    );
  }

  @override
  Future<void> close() {
    minCaloriesController.dispose();
    maxCaloriesController.dispose();
    minPriceController.dispose();
    maxPriceController.dispose();
    return super.close();
  }
}
