import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/profile/logic/localization_cubit.dart';

import '../../../../core/helpers/constants.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../data/models/profile_item_model.dart';

class ProfileItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback? onTap;
  final ProfileItemType type;
  final bool last;

  const ProfileItemWidget({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    required this.type,
    this.last = false,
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
                colorFilter: ColorFilter.mode(ColorsManager.primary, BlendMode.srcIn),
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

              if (type == ProfileItemType.language)
                BlocBuilder<LocalizationCubit, Locale>(
                  builder: (context, locale) {
                    return DropdownButton<String>(
                      value: locale.languageCode,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: 'en', child: Text('English')),
                        DropdownMenuItem(value: 'ar', child: Text('العربية')),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          context.read<LocalizationCubit>().changeLanguage(value, context);
                        }
                      },
                    );
                  },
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
        if (!last)
          const Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 10),
            child: Divider(color: Color(0x4D378237), thickness: 0.6, height: 16),
          ),
      ],
    );
  }
}
