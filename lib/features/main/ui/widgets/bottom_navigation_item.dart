import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../../../../core/theming/colors.dart';

class BottomNavigationItem extends StatelessWidget {
  final int currentIndex;
  final (int, String, String, String, bool) item;
  final VoidCallback onTap;

  const BottomNavigationItem({
    super.key,
    required this.currentIndex,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = currentIndex == item.$1;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: isSelected ? const EdgeInsetsDirectional.all(5) : null,
        decoration: isSelected
            ? BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [const Color(0xFF6DBC6C), ColorsManager.primary],
                ),
              )
            : null,
        child: isSelected
            ? SvgPicture.asset(item.$4, width: 22, height: 22, matchTextDirection: true)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(item.$3, width: 24, height: 24, matchTextDirection: true),
                  Text(
                    item.$2,
                    style: TextStyles.font10.copyWith(color: const Color(0xFFAFB2AE)),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
      ),
    );
  }
}
