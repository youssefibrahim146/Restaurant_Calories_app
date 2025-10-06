import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

import '../theming/styles.dart';
import '../helpers/extensions.dart';
import 'package:flutter/material.dart';

class AppDialog extends StatelessWidget {
  final String icon;
  final String title;
  final String message;
  final Widget? cancelButton;
  final Widget? confirmButton;
  final VoidCallback? onClose;
  final Color titleColor;
  final String? titleSuffix;
  final Color? titleSuffixColor;
  final bool question;

  const AppDialog({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.confirmButton,
    this.cancelButton,
    this.onClose,
    this.titleColor = ColorsManager.primary,
    this.titleSuffix,
    this.question = false,
    this.titleSuffixColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsetsDirectional.symmetric(horizontal: 20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon.isNotEmpty) ...[dialogIcon(icon: icon), 10.margin],
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: title,
                      style: TextStyles.font18SemiBold.copyWith(color: titleColor),
                      children: [
                        if (titleSuffix != null)
                          TextSpan(
                            text: titleSuffix,
                            style: TextStyles.font18SemiBold.copyWith(color: titleSuffixColor),
                          ),
                        if (question) TextSpan(text: AppStrings.questionMark),
                      ],
                    ),
                  ),
                  // Text(
                  //   title,
                  //   textAlign: TextAlign.center,
                  //   style: TextStyles.font18SemiBold.copyWith(color: titleColor),
                  // ),
                  10.margin,
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyles.font14.copyWith(color: ColorsManager.gray),
                  ),
                  15.margin,
                  if (cancelButton != null || confirmButton != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (cancelButton != null) cancelButton!,
                        if (confirmButton != null) confirmButton!,
                      ],
                    ),
                ],
              ),
            ),

            if (cancelButton == null && confirmButton == null)
              PositionedDirectional(
                top: 4,
                end: 4,
                child: IconButton(
                  onPressed: onClose,
                  icon: const Icon(Icons.close, color: Color(0xFF888A86)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget dialogIcon({required String icon}) {
    return SizedBox(width: 80, height: 80, child: SvgPicture.asset(icon, matchTextDirection: true));
  }
}
