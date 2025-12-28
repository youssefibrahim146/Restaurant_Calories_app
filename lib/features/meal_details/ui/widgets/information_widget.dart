import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class InformationWidget extends StatelessWidget {
  final int? duration;
  final int? howMany;
  final double? calories;

  const InformationWidget({
    super.key,
    required this.duration,
    required this.howMany,
    required this.calories,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (duration != null)
          _buildInformationItem(AppAssets.timer, AppStrings.during, duration.toString()),
        if (howMany != null)
          _buildInformationItem(
            AppAssets.profileTick,
            AppStrings.forString,
            '$howMany ${AppStrings.persons}',
          ),
        if (calories != null)
          _buildInformationItem(
            AppAssets.caloriesBorder,
            AppStrings.from,
            '$calories ${AppStrings.kcal}',
          ),
      ],
    );
  }

  Widget _buildInformationItem(String icon, String title, String text) {
    return Column(
      children: [
        SvgPicture.asset(
          icon,
          colorFilter: const ColorFilter.mode(Color(0xFF6D6F6B), BlendMode.srcIn),
          matchTextDirection: true,
        ),
        4.margin,
        Text(title, style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE))),
        Text(text, style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B))),
      ],
    );
  }
}
