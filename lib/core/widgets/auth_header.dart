import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/widgets/wavy_background.dart';

import '../helpers/constants.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        WavyBackground(height: 250),
        Positioned(
          left: -30,
          top: 30,
          child: Image.asset(AppStrings.leaves, width: 130, height: 120),
        ),
        Positioned(
          right: -50,
          bottom: -25,
          child: RotatedBox(
            quarterTurns: 2,
            child: Image.asset(AppStrings.leaves, width: 200, height: 190),
          ),
        ),
        Image.asset(
          AppStrings.rcLogo,
          width: MediaQuery.of(context).size.width * 0.6,
          height: 120,
        ),
      ],
    );
  }
}
