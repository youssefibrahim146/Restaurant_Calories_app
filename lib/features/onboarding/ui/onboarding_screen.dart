import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/onboarding/ui/widgets/page_widget.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/helpers/shared_pref_helper.dart';
import '../../../core/routing/routes.dart';
import '../data/models/page_model.dart';
import '../logic/onboarding_cubit.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        onPageChanged: (index) => context.read<OnboardingCubit>().navigateToPage(index),
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: pages.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => PageWidget(
          page: pages[index],
          onForwardPressed: () {
            if (_pageController.page == pages.length - 1) {
              _onboardingComplete();
            } else {
              _pageController.animateToPage(
                context.read<OnboardingCubit>().state,
                duration: Duration(milliseconds: 300),
                curve: Curves.linear,
              );
            }
          },
          onPreviousPressed: () {
            _pageController.animateToPage(
              context.read<OnboardingCubit>().state,
              duration: Duration(milliseconds: 300),
              curve: Curves.linear,
            );
          },
        ),
      ),
    );
  }

  void _onboardingComplete() {
    hasLaunchedBefore = true;
    SharedPrefHelper.setData(SharedPrefKeys.hasLaunchedBefore, true);
    context.pushReplacementNamed(Routes.loginScreen);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
