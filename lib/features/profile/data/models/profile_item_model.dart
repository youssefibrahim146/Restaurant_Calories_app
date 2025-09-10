import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';

enum ProfileItemType { settings, others }

class ProfileItemModel {
  final String title;
  final String icon;
  final String? route;
  final ProfileItemType type;

  ProfileItemModel({required this.title, required this.icon, this.route, required this.type});
}

List<ProfileItemModel> ordersDetails = [
  ProfileItemModel(
    title: 'Last Matched Meal',
    icon: AppStrings.bowlSteam,
    route: Routes.lastMatchedMealsScreen,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(
    title: 'Liked Meals',
    icon: AppStrings.heart,
    route: Routes.likedMealsScreen,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(
    title: 'Liked Restaurants',
    icon: AppStrings.forkKnife,
    route: Routes.likedRestaurantsScreen,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(
    title: 'Cart',
    icon: AppStrings.cartIcon,
    route: Routes.lastMatchedMealsScreen,
    type: ProfileItemType.others,
  ),
];

List<ProfileItemModel> settings = [
  ProfileItemModel(
    title: 'Notifications',
    icon: AppStrings.notification,
    type: ProfileItemType.settings,
  ),
];

List<ProfileItemModel> userActions = [
  ProfileItemModel(
    title: 'Create Group',
    icon: AppStrings.communityIcon,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(
    title: 'Add new friend',
    icon: AppStrings.profileAddIcon,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(
    title: 'Change Password',
    icon: AppStrings.changePasswordIcon,
    type: ProfileItemType.others,
    route: Routes.changePasswordScreen,
  ),
  ProfileItemModel(
    title: 'Delete Account',
    icon: AppStrings.deleteAccountIcon,
    type: ProfileItemType.others,
  ),
  ProfileItemModel(title: 'Logout', icon: AppStrings.logout, type: ProfileItemType.others),
];
