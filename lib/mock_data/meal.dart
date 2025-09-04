import 'package:restaurant_calorie/mock_data/restaurant.dart';

import 'meal_ingredients.dart';

class Meal {
  final String imageUrl;
  final String name;
  final int price;
  final Restaurant restaurant;
  final MealIngredients ingredients;
  final String duration;
  final int howMany;
  final double kilometers;

  Meal({
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.restaurant,
    required this.ingredients,
    required this.duration,
    required this.howMany,
    required this.kilometers,
  });
}

final List<Meal> allMeals = [
  ...fastFood.expand((r) => r.meals),
  ...luxury.expand((r) => r.meals),
  ...coffeeShops.expand((r) => r.meals),
];

final List<Meal> fastFoodMeals = fastFood.expand((r) => r.meals).toList();
final List<Meal> luxuryMeals = luxury.expand((r) => r.meals).toList();
final List<Meal> coffeeMeals = coffeeShops.expand((r) => r.meals).toList();
