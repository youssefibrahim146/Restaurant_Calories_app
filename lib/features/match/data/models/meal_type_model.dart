import '../../../../core/helpers/constants.dart';

class MealTypeModel {
  final String title;
  final String image;
  final String selectedImage;

  MealTypeModel({required this.title, required this.image, required this.selectedImage});
}

List<MealTypeModel> mealTypes = [
  MealTypeModel(
    image: AppStrings.breakfastImage,
    selectedImage: AppStrings.breakfastImageSelected,
    title: "Breakfast",
  ),
  MealTypeModel(
    image: AppStrings.lunchImage,
    selectedImage: AppStrings.lunchImageSelected,
    title: "Lunch",
  ),
  MealTypeModel(
    image: AppStrings.dinnerImage,
    selectedImage: AppStrings.dinnerImageSelected,
    title: "Dinner",
  ),
  MealTypeModel(
    image: AppStrings.snacksImage,
    selectedImage: AppStrings.snacksImageSelected,
    title: "Snacks",
  ),
];
