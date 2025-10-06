import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';

class SectionHeader extends StatelessWidget {
  final String icon;
  final String title;
  const SectionHeader({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          width: 16,
          height: 16,
          colorFilter: ColorFilter.mode(ColorsManager.primary, BlendMode.srcIn), matchTextDirection: true,
        ),
        4.margin,
        Text(
          title,
          style: TextStyles.font14Medium.copyWith(
            color: const Color(0xFF252725),
          ),
        ),
      ],
    );
  }
}
