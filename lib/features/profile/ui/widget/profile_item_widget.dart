import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/helpers/constants.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../data/models/profile_item_model.dart';

class ProfileItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback? onTap;
  final ProfileItemType type;

  const ProfileItemWidget({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
                colorFilter: ColorFilter.mode(
                  ColorsManager.gray,
                  BlendMode.srcIn,
                ),
                matchTextDirection: true,
              ),
              4.margin,
              Expanded(
                child: Text(
                  title,
                  style: TextStyles.font14SemiBold.copyWith(
                    color: title == AppStrings.logout
                        ? const Color(0xFFFF4141)
                        : const Color(0xFF234424),
                  ),
                ),
              ),
              if (type == ProfileItemType.others)
                RotatedBox(
                  quarterTurns: 2,
                  child: SvgPicture.asset(
                    AppAssets.arrowLeft,
                    width: 20,
                    height: 20,
                    matchTextDirection: true,
                  ),
                ),
              if (type == ProfileItemType.settings)
                Transform.scale(
                  scale: 0.6,
                  child: Switch(
                    value: true,
                    onChanged: (value) {},
                    activeThumbColor: const Color(0xFFF5F5F5),
                    activeTrackColor: const Color(0xFF5E5FD2),
                    inactiveThumbColor: const Color(0xFF757575),
                    inactiveTrackColor: Colors.white,
                    padding: EdgeInsetsDirectional.zero,
                  ),
                ),
            ],
          ),
        ),
        if (type == ProfileItemType.others) 8.margin,
      ],
    );
  }
}
