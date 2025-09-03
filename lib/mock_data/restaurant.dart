import 'meal.dart';
import 'meal_ingredients.dart';

enum RestaurantType { coffee, fastFood, luxury }

class Restaurant {
  final String imageUrl;
  final String name;
  final String locationDetails;
  final String time;
  final String distance;
  final double rating;
  final int reviews;
  final RestaurantType type;
  final List<Meal> meals;

  Restaurant({
    required this.imageUrl,
    required this.name,
    required this.locationDetails,
    required this.time,
    required this.distance,
    required this.rating,
    required this.reviews,
    required this.type,
    required this.meals,
  });
}

List<Meal> generateMeals(Restaurant restaurant) {
  return List.generate(
    5,
    (index) => Meal(
      imageUrl: 'assets/images/pizza.jpg',
      name: 'Classic Veggie Pizza',
      price: 10,
      kilometers: 1.5,
      restaurant: restaurant,
      ingredients: MealIngredients(
        calories: 650,
        fat: 13,
        protein: 11,
        carbs: 34,
        veggiesPercentage: 20,
        ingredient:
            'Whole wheat crust, tomato sauce, mozzarella cheese, pepperoni, mushrooms, green peppers, olives.',
      ),
      duration: '00h:20m:00s',
      howMany: 1,
    ),
  );
}

final List<Restaurant> fastFood = List.generate(10, (index) {
  final restaurant = Restaurant(
    imageUrl: 'assets/images/download.jpeg',
    name: 'MacDonald\'s',
    locationDetails: 'locationDetails',
    time: '00h:35m:40s',
    distance: '1.5 Km away',
    rating: 4.2,
    reviews: 40,
    type: RestaurantType.fastFood,
    meals: [],
  );
  return Restaurant(
    imageUrl: restaurant.imageUrl,
    name: restaurant.name,
    locationDetails: restaurant.locationDetails,
    time: restaurant.time,
    distance: restaurant.distance,
    rating: restaurant.rating,
    reviews: restaurant.reviews,
    type: restaurant.type,
    meals: generateMeals(restaurant),
  );
});

final List<Restaurant> coffeeShops = List.generate(10, (index) {
  final restaurant = Restaurant(
    imageUrl: 'assets/images/starbucks.jpg',
    name: 'Starbucks',
    locationDetails: 'locationDetails',
    time: '00h:35m:40s',
    distance: '1.5 Km away',
    rating: 4.2,
    reviews: 40,
    type: RestaurantType.coffee,
    meals: [],
  );
  return Restaurant(
    imageUrl: restaurant.imageUrl,
    name: restaurant.name,
    locationDetails: restaurant.locationDetails,
    time: restaurant.time,
    distance: restaurant.distance,
    rating: restaurant.rating,
    reviews: restaurant.reviews,
    type: restaurant.type,
    meals: generateMeals(restaurant),
  );
});

final List<Restaurant> luxury = List.generate(10, (index) {
  final restaurant = Restaurant(
    imageUrl: 'assets/images/download.jpeg',
    name: 'Luxury Place',
    locationDetails: 'locationDetails',
    time: '00h:35m:40s',
    distance: '1.5 Km away',
    rating: 4.2,
    reviews: 40,
    type: RestaurantType.luxury,
    meals: [],
  );
  return Restaurant(
    imageUrl: restaurant.imageUrl,
    name: restaurant.name,
    locationDetails: restaurant.locationDetails,
    time: restaurant.time,
    distance: restaurant.distance,
    rating: restaurant.rating,
    reviews: restaurant.reviews,
    type: restaurant.type,
    meals: generateMeals(restaurant),
  );
});
