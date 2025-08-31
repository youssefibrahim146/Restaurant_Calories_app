import 'package:restaurant_calorie/core/helpers/constants.dart';

class Category {
  final String image;
  final String name;

  Category({required this.image, required this.name});
}

List<Category> categories = [
  Category(image: AppStrings.luxury, name: AppStrings.luxuryRestaurant),
  Category(image: AppStrings.fastFood, name: AppStrings.fastFoodRestaurant),
  Category(image: AppStrings.coffee, name: AppStrings.coffeeShops),
];
