import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

class MealDetailsArguments {
  final Meal meal;
  final Restaurant? restaurant;

  MealDetailsArguments({required this.meal, this.restaurant});
}
