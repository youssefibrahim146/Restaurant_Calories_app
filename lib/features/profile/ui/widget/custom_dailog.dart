import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

enum DialogType { delete, logout }

class CustomDialog extends StatelessWidget {
  final DialogType type;

  const CustomDialog({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    String prefix = "";
    String highlight = "";
    String suffix = "";
    String description = "";
    String actionText = "";
    Color actionColor = const Color(0xFFFF4141);
    String? iconPath;

    switch (type) {
      case DialogType.delete:
        prefix = AppStrings.areyousureyouwantto;
        highlight = AppStrings.deleteyouraccount;
        suffix = "?";
        description = AppStrings.delet4;
        actionText = AppStrings.delete;
        actionColor = const Color(0xFFFF4141);
        iconPath = AppStrings.userremove2;
        break;

      case DialogType.logout:
        prefix = AppStrings.areyousureyouwantto;
        highlight = AppStrings.logout4;
        suffix = "?";
        description = AppStrings.logout3;
        actionText = AppStrings.logoutButton;
        actionColor = const Color(0xFFFF4141);
        iconPath = AppStrings.logout2;
        break;
    }

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      child: Padding(
        padding: const EdgeInsets.only(
          top: 16,
          right: 10,
          bottom: 16,
          left: 10,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset(AppStrings.closecircle),
              ),
            ),

            10.margin,

            SvgPicture.asset(iconPath),

            15.margin,

            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyles.font18SemiBold.copyWith(
                    color: Color(0xFF252725),
                  ),
                  children: [
                    TextSpan(text: prefix),

                    TextSpan(
                      text: highlight,
                      style: TextStyles.font18SemiBold.copyWith(
                        color: Color(0xFFFF4141),
                      ),
                    ),
                    TextSpan(text: suffix),
                  ],
                ),
              ),
            ),

            10.margin,
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyles.font14Regulatr.copyWith(
                color: Color(0xFF6D6F6B),
              ),
            ),

            20.margin,

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Color(0xFF6D6F6B), width: 1),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),

                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      AppStrings.cancel,
                      style: TextStyles.font16Medium.copyWith(
                        color: Color(0xFF6D6F6B),
                      ),
                    ),
                  ),
                ),
                10.margin,
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(color: Color(0xFF6D6F6B)),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.symmetric(vertical: 6),
                      backgroundColor: actionColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      actionText,
                      style: TextStyles.font16Medium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
