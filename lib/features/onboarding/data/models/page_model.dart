import 'package:restaurant_calorie/core/helpers/constants.dart';

class PageModel {
  final String image;
  final String title;
  final String subTitle;
  final String body;

  PageModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.body,
  });
}

List<PageModel> pages = [
  PageModel(
    image: AppStrings.firstOnboardingImage,
    title: AppStrings.firstOnboardingTitle,
    subTitle: AppStrings.firstOnboardingSubTitle,
    body: AppStrings.firstOnboardingBody,
  ),
  PageModel(
    image: AppStrings.secondOnboardingImage,
    title: AppStrings.secondOnboardingTitle,
    subTitle: AppStrings.secondOnboardingSubTitle,
    body: AppStrings.secondOnboardingBody,
  ),
  PageModel(
    image: AppStrings.thirdOnboardingImage,
    title: AppStrings.thirdOnboardingTitle,
    subTitle: AppStrings.thirdOnboardingSubTitle,
    body: AppStrings.thirdOnboardingBody,
  ),
];
