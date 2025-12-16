import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';

enum ProfileItemType { settings, language , others }

class ProfileItemModel {
  final String title;
  final String icon;
  final String? route;
  final ProfileItemType type;

  ProfileItemModel({required this.title, required this.icon, this.route, required this.type});
}

List<ProfileItemModel> get ordersDetails => [
  // ProfileItemModel(
  //   title: 'Last Matched Meal',
  //   icon: AppAssets.bowlSteam,
  //   route: Routes.lastMatchedMealsScreen,
  //   type: ProfileItemType.others,
  // ),
  ProfileItemModel(
    title: AppStrings.likedMeals,
    icon: AppAssets.heart,
    route: Routes.likedMealsScreen,
    type: ProfileItemType.others,
  ),
  // ProfileItemModel(
  //   title: 'Liked Restaurants',
  //   icon: AppAssets.forkKnife,
  //   route: Routes.likedRestaurantsScreen,
  //   type: ProfileItemType.others,
  // ),
  // ProfileItemModel(
  //   title: 'Cart',
  //   icon: AppAssets.cartIcon,
  //   route: Routes.lastMatchedMealsScreen,
  //   type: ProfileItemType.others,
  // ),
];

List<ProfileItemModel> get settings => [
  // ProfileItemModel(
  //   title: 'Notifications',
  //   icon: AppAssets.notification,
  //   type: ProfileItemType.settings,
  // ),
  ProfileItemModel(title: 'Language', icon: AppAssets.translateIcon, type: ProfileItemType.others),
];

List<ProfileItemModel> get userActions => [
  // ProfileItemModel(
  //   title: AppStrings.changePassword,
  //   icon: AppAssets.changePasswordIcon,
  //   type: ProfileItemType.others,
  //   route: Routes.changePasswordScreen,
  // ),
  ProfileItemModel(
    title: AppStrings.language,
    icon: AppAssets.translateIcon,
    type: ProfileItemType.language,
  ),
  ProfileItemModel(
    title: AppStrings.accountOwnership,
    icon: AppAssets.settingIcon,
    type: ProfileItemType.others,
    route: Routes.accountOwnershipScreen,
  ),
  ProfileItemModel(
    title: AppStrings.aboutRc,
    icon: AppAssets.aboutRc,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(
    title: AppStrings.getHelp,
    icon: AppAssets.helpIcon,
    type: ProfileItemType.others,
  ),
  // ProfileItemModel(
  //   title: AppStrings.deleteAccount,
  //   icon: AppAssets.deleteAccountIcon,
  //   type: ProfileItemType.others,
  // ),
  // ProfileItemModel(
  //   title: AppStrings.logout,
  //   icon: AppAssets.logoutIcon,
  //   type: ProfileItemType.others,
  // ),
];

List<ProfileItemModel> get accountOwnership => [
  ProfileItemModel(
    title: AppStrings.changePassword,
    icon: AppAssets.changePasswordIcon,
    type: ProfileItemType.others,
    route: Routes.changePasswordScreen,
  ),
  ProfileItemModel(
    title: AppStrings.deleteAccount,
    icon: AppAssets.deleteAccountIcon,
    type: ProfileItemType.others,
    route: Routes.deleteAccountScreen,
  ),
];
