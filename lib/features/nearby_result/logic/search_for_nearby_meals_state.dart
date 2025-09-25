import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

part 'search_for_nearby_meals_state.freezed.dart';

@freezed
class SearchForNearbyMealsState with _$SearchForNearbyMealsState {
  const factory SearchForNearbyMealsState.initial() = _Initial;
  const factory SearchForNearbyMealsState.loading() = _Loading;
  const factory SearchForNearbyMealsState.success(List<Meal> meals) = _Success;
  const factory SearchForNearbyMealsState.error(String message) = _Error;
}