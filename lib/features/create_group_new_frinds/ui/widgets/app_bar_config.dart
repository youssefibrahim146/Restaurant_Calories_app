import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';

class AppBarConfig {
  final String title;
  final Widget? actionIcon;

  AppBarConfig({required this.title, this.actionIcon});
}

List<AppBarConfig> mockAppBars = [
  AppBarConfig(
    title: AppStrings.createGroups,
    actionIcon: SvgPicture.asset(
      AppStrings.addSquareIcon,
      height: 22,
      width: 22,
    ),
  ),
  AppBarConfig(
    title: AppStrings.addNewFriend,
    actionIcon: SvgPicture.asset(AppStrings.profileAdd, height: 22, width: 22),
  ),
];
