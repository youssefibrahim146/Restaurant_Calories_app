import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';

class BottomNavigationCubit extends Cubit<int> {
  BottomNavigationCubit() : super(0);

  List<(int, String, String, String)> bottomNavigationBarItems = [
    (0, AppStrings.home, AppAssets.homeIcon, AppAssets.homeSelectedIcon),
    (1, AppStrings.match, AppAssets.matchIcon, AppAssets.matchSelectedIcon),
    (2, AppStrings.nearby, AppAssets.nearbyIcon, AppAssets.nearbySelectedIcon),
    (3, AppStrings.community, AppAssets.communityIcon, AppAssets.communitySelectedIcon),
    (4, AppStrings.profile, AppAssets.profileIcon, AppAssets.profileSelectedIcon),
  ];

  void navigateToTab(int index) {
    emit(index);
  }
}
