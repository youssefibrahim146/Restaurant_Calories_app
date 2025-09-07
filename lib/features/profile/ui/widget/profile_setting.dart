import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class ProfileSetting extends StatelessWidget {
  const ProfileSetting({
    Key? key,
    required this.iconpath,
    required this.title,
    required this.trailing,
  }) : super(key: key);
  final String iconpath;
  final String title;
  final Widget trailing;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SvgPicture.asset(iconpath),
          6.margin,
          Expanded(
            child: Text(
              title,
              style: TextStyles.font14Medium.copyWith(color: Color(0xFF234424)),
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
