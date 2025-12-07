import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_type.dart';


class Category {
  final String image;
  final String name;
  final RestaurantType type;

  Category({required this.image, required this.name, required this.type});
}

List<Category> get categories => [
  Category(
    image: AppAssets.luxuryRestaurantIcon,
    name: AppStrings.luxuryRestaurant,
    type: RestaurantType.luxury,
  ),
  Category(
    image: AppAssets.fastFoodRestaurantIcon,
    name: AppStrings.fastFoodRestaurant,
    type: RestaurantType.fastFood,
  ),
  Category(
    image: AppAssets.coffeeShop,
    name: AppStrings.coffeeShops,
    type: RestaurantType.coffeeShop,
  ),
];
