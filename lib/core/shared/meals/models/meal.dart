import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

part 'meal.g.dart';

@JsonSerializable()
class Meal {
  final String id;
  final String name;
  final double calories;
  final double price;
  final String ingredients;
  final double fat;
  final double protein;
  final double carbs;
  final double veggiesPct;
  final int duration;
  final int persons;
  final String imageUrl;
  final String restaurantId;
  final Restaurant? restaurant;
  final String size;
  final String option;

  Meal({
    required this.id,
    required this.name,
    required this.calories,
    required this.price,
    required this.ingredients,
    required this.fat,
    required this.protein,
    required this.carbs,
    required this.veggiesPct,
    required this.duration,
    required this.persons,
    required this.imageUrl,
    required this.restaurantId,
    this.restaurant,
    required this.size,
    required this.option,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);
}
