import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

part 'filter_result_state.freezed.dart';

@freezed
abstract class FilterResultState with _$FilterResultState {
  const factory FilterResultState({
    required Set<String> selectedCategories,
    required List<Meal> filteredMeals,
  }) = _FilterResultState;
}
