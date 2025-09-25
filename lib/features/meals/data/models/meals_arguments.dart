import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_type.dart';

class MealsArguments {
  final List<Meal> meals;
  final String title;
  final RestaurantType? type;
  final Restaurant? restaurant;

  MealsArguments({required this.meals, required this.title, this.type,  this.restaurant});
}
