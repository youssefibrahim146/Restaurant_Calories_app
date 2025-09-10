import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/features/main/ui/widgets/bottom_navigation.dart';

import '../../../core/widgets/common_app_bar.dart';
import '../logic/bottom_navigation_cubit.dart';

class MainScreens extends StatelessWidget {
  final List<Widget> screens;

  const MainScreens({super.key, required this.screens});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavigationCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: currentIndex == 1
              ? CommonAppBar(
                  title: AppStrings.calorieMatch,
                  actionIcon: SvgPicture.asset(AppStrings.repeatCircle),
                )
              : null,
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(child: screens[currentIndex]),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: Padding(padding: EdgeInsets.all(16), child: const BottomNavigation()),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
