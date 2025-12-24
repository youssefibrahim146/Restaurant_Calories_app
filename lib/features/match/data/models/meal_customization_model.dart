import 'package:restaurant_calorie/core/helpers/constants.dart';

class MealCustomizationModel {
  final String title;

  MealCustomizationModel({required this.title});
}

List<MealCustomizationModel> get mealCustomizations => [
  MealCustomizationModel(title: AppStrings.noBread),
  MealCustomizationModel(title: AppStrings.lowFat),
  MealCustomizationModel(title: AppStrings.highProtein),
  MealCustomizationModel(title: AppStrings.vegan),
  MealCustomizationModel(title: AppStrings.noSugar),
  MealCustomizationModel(title: AppStrings.glutenFree),
  MealCustomizationModel(title: AppStrings.dairyFree),
  MealCustomizationModel(title: AppStrings.lowCarb),
  MealCustomizationModel(title: AppStrings.ketoFriendly),
];
