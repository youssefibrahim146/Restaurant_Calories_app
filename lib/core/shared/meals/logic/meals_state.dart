import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

part 'meals_state.freezed.dart';

@freezed
class MealsState with _$MealsState {
  const factory MealsState.initial() = _Initial;
  const factory MealsState.loading() = _Loading;
  const factory MealsState.success(List<Meal> meals) = _Success;
  const factory MealsState.error(String message) = _Error;
}