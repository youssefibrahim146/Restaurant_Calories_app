import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'match_state.dart';

class MatchCubit extends Cubit<MatchState> {
  MatchCubit()
    : super(
        MatchState(
          mealTypes: [],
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
  final TextEditingController orderLocationController = TextEditingController();


  void toggleMealType(String selected) {
    final updated = state.mealTypes.contains(selected)
        ? state.mealTypes.where((m) => m != selected).toList()
        : [...state.mealTypes, selected];

    emit(state.copyWith(mealTypes: updated));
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
    final max = double.tryParse(maxCaloriesController.text) ?? 0;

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
    final max = double.tryParse(maxPriceController.text) ?? 0;

    if (min <= max) {
      emit(state.copyWith(price: RangeValues(min, max)));
    }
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
