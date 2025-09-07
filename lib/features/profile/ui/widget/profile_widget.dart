// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class ProfileWidget extends StatelessWidget {
  ProfileWidget({
    Key? key,
    required this.iconpath,
    required this.title,
    this.onTap,
    required this.trailingChevron,
  }) : super(key: key);
  final String iconpath;
  final String title;
  final VoidCallback? onTap;
  final bool trailingChevron;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            SvgPicture.asset(iconpath),
            4.margin,
            Expanded(
              child: Text(
                title,
                style: TextStyles.font14Medium.copyWith(
                  color: Color(0xFF234424),
                ),
              ),
            ),
            if (trailingChevron) SvgPicture.asset(AppStrings.arrowRigh),
          ],
        ),
      ),
    );
  }
}
