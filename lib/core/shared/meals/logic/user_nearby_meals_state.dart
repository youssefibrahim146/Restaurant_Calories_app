import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

part 'user_nearby_meals_state.freezed.dart';

@freezed
class UserNearbyMealsState with _$UserNearbyMealsState {
  const factory UserNearbyMealsState.initial() = _Initial;
  const factory UserNearbyMealsState.loading() = _Loading;
  const factory UserNearbyMealsState.success(List<Meal> meals) = _Success;
  const factory UserNearbyMealsState.error(String message) = _Error;
}