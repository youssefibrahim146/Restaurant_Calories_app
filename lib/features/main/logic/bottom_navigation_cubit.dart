import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';

class BottomNavigationCubit extends Cubit<int> {
  BottomNavigationCubit() : super(0);

  List<(int, String, String, String, bool)> get bottomNavigationBarItems => [
    (0, AppStrings.home, AppAssets.homeIcon, AppAssets.homeSelectedIcon, false),
    (1, AppStrings.match, AppAssets.matchIcon, AppAssets.matchSelectedIcon, false),
    (2, AppStrings.nearby, AppAssets.nearbyIcon, AppAssets.nearbySelectedIcon, false),
    (3, AppStrings.community, AppAssets.communityIcon, AppAssets.communitySelectedIcon, true),
    (4, AppStrings.profile, AppAssets.profileIcon, AppAssets.profileSelectedIcon, true),
  ];

  void navigateToTab(int index) {
    emit(index);
  }
}
