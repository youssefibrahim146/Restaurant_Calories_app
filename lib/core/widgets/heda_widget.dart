import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/gradient_icon.dart';

import '../theming/styles.dart';

class HedaWidget extends StatelessWidget {
  const HedaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
          text: TextSpan(
            text: AppStrings.developedBy,
            style: TextStyles.font12Medium.copyWith(color: Colors.black),
            children: [
              TextSpan(
                text: AppStrings.heda,
                style: TextStyles.font14Bold.copyWith(color: Colors.black),
              ),
              if (Localizations.localeOf(context).languageCode == 'en')
                TextSpan(text: AppStrings.team),
            ],
          ),
        ),
        // 5.margin,
        // GradientIcon(
        //   icon: Icons.favorite,
        //   size: 16,
        //   gradient: LinearGradient(
        //     begin: Alignment.topCenter,
        //     end: Alignment.bottomCenter,
        //     colors: [Color(0xFF090855), Color(0xFF1C32AA)],
        //   ),
        // ),
      ],
    );
  }
}
