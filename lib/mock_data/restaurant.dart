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
    8,
    (index) => Meal(
      imageUrl: index == 0
          ? 'assets/images/pizza.jpg'
          : index == 1
          ? 'assets/images/meat.jpg'
          : index == 2
          ? 'assets/images/meal1.jpg'
          : index == 3
          ? 'assets/images/meal2.jpg'
          : index == 4
          ? 'assets/images/meal3.jpg'
          : index == 5
          ? 'assets/images/meal4.jpg'
          : index == 6
          ? 'assets/images/meal5.jpg'
          : 'assets/images/meal6.jpg',
      name: 'Classic Veggie Pizza',
      price: index % 2 == 0 ? 100 : 350,
      kilometers: index % 2 == 0 ? 2.9 : 1.5,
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

final List<Restaurant> fastFood = List.generate(5, (index) {
  final restaurant = Restaurant(
    imageUrl: index == 0
        ? 'assets/images/mcdonald.jpg'
        : index == 1
        ? 'assets/images/burger_king.jpg'
        : index == 2
        ? 'assets/images/hardees.jpg'
        : index == 3
        ? 'assets/images/kfc.jpg'
        : 'assets/images/domino.png',
    name: index == 0
        ? 'MacDonald\'s'
        : index == 1
        ? 'Burger King'
        : index == 2
        ? 'Hardee\'s'
        : index == 3
        ? 'KFC'
        : 'Domino',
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

final List<Restaurant> coffeeShops = List.generate(5, (index) {
  final restaurant = Restaurant(
    imageUrl: index == 0
        ? 'assets/images/starbucks.jpg'
        : index == 1
        ? 'assets/images/caribou.jpg'
        : index == 2
        ? 'assets/images/the coffee bean.jpg'
        : index == 3
        ? 'assets/images/krispy_kreme.jpg'
        : 'assets/images/dunkin.jpg',
    name: index == 0
        ? 'Starbucks'
        : index == 1
        ? 'Caribou'
        : index == 2
        ? 'The Coffee Bean & Tea Leaf'
        : index == 3
        ? 'Krispy Kreme'
        : 'Dunkin',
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
