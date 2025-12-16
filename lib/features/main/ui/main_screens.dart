import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_cubit.dart';
import 'package:restaurant_calorie/features/accept_friend_request/ui/accept_friend_request_screen.dart';
import 'package:restaurant_calorie/features/create_group/logic/my_friends_cubit.dart';
import 'package:restaurant_calorie/features/main/ui/widgets/bottom_navigation.dart';
import 'package:restaurant_calorie/features/profile/logic/localization_cubit.dart';

import '../../../core/routing/routes.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../logic/bottom_navigation_cubit.dart';

class MainScreens extends StatelessWidget {
  final List<Widget> screens;

  const MainScreens({super.key, required this.screens});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocalizationCubit, Locale>(
      builder: (context, locale) {
        return BlocBuilder<BottomNavigationCubit, int>(
          builder: (context, currentIndex) {
            return Scaffold(
              key: ValueKey(locale.languageCode),
              resizeToAvoidBottomInset: false,
              appBar:
                  currentIndex == 1 || currentIndex == 2 || currentIndex == 3 || currentIndex == 4
                  ? CommonAppBar(
                      enableBack: false,
                      title: currentIndex == 1
                          ? AppStrings.calorieMatch
                          : currentIndex == 2
                          ? AppStrings.orderLocation
                          : currentIndex == 3
                          ? AppStrings.community
                          : AppStrings.profileNoSpace,
                      actionIcon: currentIndex == 1 || currentIndex == 2
                          ? SvgPicture.asset(
                              AppAssets.repeatCircle,
                              colorFilter: ColorFilter.mode(ColorsManager.primary, BlendMode.srcIn),
                              matchTextDirection: true,
                            )
                          : currentIndex == 3
                          ? GestureDetector(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => MultiBlocProvider(
                                    providers: [
                                      BlocProvider(create: (context) => getIt<AcceptFriendCubit>()),
                                      BlocProvider.value(value: context.read<MyFriendsCubit>()),
                                    ],
                                    child: AcceptFriendRequestScreen(),
                                  ),
                                ),
                              ),
                              child: SvgPicture.asset(
                                AppAssets.communitySelectedIcon,
                                colorFilter: ColorFilter.mode(
                                  const Color(0xFF285328),
                                  BlendMode.srcIn,
                                ),
                                matchTextDirection: true,
                              ),
                            )
                          : currentIndex == 4
                          ? GestureDetector(
                              onTap: () => context.pushNamed(Routes.editProfileScreen),
                              child: SvgPicture.asset(AppAssets.edit, matchTextDirection: true),
                            )
                          : null,
                    )
                  : null,
              body: SafeArea(
                bottom: !Platform.isIOS,
                child: Stack(
                  children: [
                    Positioned.fill(child: screens[currentIndex]),
                    Align(
                      alignment: AlignmentGeometry.bottomCenter,
                      child: Padding(
                        padding: EdgeInsetsDirectional.all(16),
                        child: const BottomNavigation(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
