import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';

class BottomNavigationCubit extends Cubit<int> {
  BottomNavigationCubit() : super(0);

  List<(int, String, String, String)> bottomNavigationBarItems = [
    (0, 'Home', AppStrings.homeIcon, AppStrings.homeSelectedIcon),
    (1, 'Match', AppStrings.matchIcon, AppStrings.matchSelectedIcon),
    (2, 'Nearby', AppStrings.nearbyIcon, AppStrings.nearbySelectedIcon),
    (3, 'Community', AppStrings.communityIcon, AppStrings.communitySelectedIcon),
    (4, 'Profile', AppStrings.profileIcon, AppStrings.profileSelectedIcon),
  ];

  void navigateToTab(int index) {
    emit(index);
  }
}
