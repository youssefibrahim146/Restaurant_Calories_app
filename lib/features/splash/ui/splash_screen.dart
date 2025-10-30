import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/wavy_background.dart';

import '../../../core/routing/routes.dart';
import '../../../core/shared/user/logic/user_cubit.dart';
import '../../../core/widgets/heda_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      await context.read<UserCubit>().initUserLocation();
    } catch (e) {
      debugPrint("Failed to get location: $e");
    }

    await Future.delayed(const Duration(seconds: 1));

    if (hasLaunchedBefore) {
      if (isLoggedInUser) {
        context.pushNamedAndRemoveUntil(
          Routes.mainScreens,
          predicate: (_) => false,
        );
      } else {
        //     context.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: (_) => false);
        context.pushNamedAndRemoveUntil(
          Routes.onboardingScreen,
          predicate: (_) => false,
        );
      }
    } else {
      context.pushNamedAndRemoveUntil(
        Routes.onboardingScreen,
        predicate: (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          WavyBackground(height: MediaQuery.of(context).size.height),
          Positioned(
            left: -30,
            top: 30,
            child: Image.asset(AppAssets.leaves, width: 200, height: 200),
          ),
          Positioned(
            right: -50,
            bottom: -25,
            child: RotatedBox(
              quarterTurns: 2,
              child: Image.asset(AppAssets.leaves, width: 300, height: 300),
            ),
          ),
          Center(
            child: Image.asset(
              AppAssets.rcLogo,
              width: MediaQuery.of(context).size.width * 0.7,
              height: 120,
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 20),
            child: HedaWidget(),
          ),
        ],
      ),
    );
  }
}
