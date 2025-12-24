import '../../../../core/helpers/constants.dart';

class MealTypeModel {
  final String title;
  final String image;
  final String selectedImage;

  MealTypeModel({required this.title, required this.image, required this.selectedImage});
}

List<MealTypeModel> get mealTypes => [
  MealTypeModel(
    image: AppAssets.breakfastImage,
    selectedImage: AppAssets.breakfastImageSelected,
    title: AppStrings.breakfast,
  ),
  MealTypeModel(
    image: AppAssets.lunchImage,
    selectedImage: AppAssets.lunchImageSelected,
    title: AppStrings.lunch,
  ),
  MealTypeModel(
    image: AppAssets.dinnerImage,
    selectedImage: AppAssets.dinnerImageSelected,
    title: AppStrings.dinner,
  ),
  MealTypeModel(
    image: AppAssets.snacksImage,
    selectedImage: AppAssets.snacksImageSelected,
    title: AppStrings.snacks,
  ),
];
