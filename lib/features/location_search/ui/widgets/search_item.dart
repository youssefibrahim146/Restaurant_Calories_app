import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';

class SearchItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final double? distance;
  final VoidCallback? onTap;

  const SearchItem({
    super.key,
    required this.title,
    required this.subtitle,
    this.distance,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  height: 35,
                  width: 35,
                  decoration: const BoxDecoration(color: Color(0xFFEAEAEA), shape: BoxShape.circle),
                  child: Icon(Icons.location_on_outlined, color: Color(0xFF234424), size: 20),
                ),
                if (distance != null)
                  Text(
                    '${distance!.toStringAsFixed(1)} ${AppStrings.km}',
                    style: TextStyles.font12.copyWith(color: ColorsManager.gray),
                  ),
              ],
            ),
            12.margin,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyles.font16SemiBold.copyWith(color: const Color(0xFF101010)),
                  ),
                  5.margin,
                  Text(subtitle, style: TextStyles.font14.copyWith(color: ColorsManager.gray)),
                ],
              ),
            ),
            const Icon(Icons.north_east, size: 20, color: Color(0xFF234424)),
          ],
        ),
      ),
    );
  }
}
