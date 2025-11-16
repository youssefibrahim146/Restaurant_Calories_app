import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../theming/colors.dart';
import '../theming/styles.dart';

class AppButton extends StatelessWidget {
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? buttonWidth;
  final double? buttonHeight;
  final TextStyle? textStyle;
  final String buttonText;
  final VoidCallback onPressed;
  final Widget? icon;
  final bool isRightIcon;
  final double borderWidth;

  const AppButton({
    super.key,
    this.icon,
    this.textStyle,
    this.borderColor,
    this.borderRadius = 8,
    this.buttonHeight = 36,
    this.isRightIcon = true,
    this.buttonWidth = double.infinity,
    this.backgroundColor = ColorsManager.primary,
    required this.buttonText,
    required this.onPressed,
    this.borderWidth = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius!),
            side: BorderSide(color: borderColor ?? backgroundColor!, width: borderWidth),
          ),
        ),
        overlayColor: WidgetStatePropertyAll(backgroundColor!.withValues(alpha: 0.1)),
        backgroundColor: WidgetStatePropertyAll(backgroundColor),
        fixedSize: WidgetStateProperty.all(Size(buttonWidth!, buttonHeight!)),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isRightIcon) icon ?? const SizedBox.shrink(),
          if (!isRightIcon) icon != null ? 5.margin : const SizedBox.shrink(),
          Text(
            buttonText,
            style: textStyle ?? TextStyles.font18Medium.copyWith(color: Color(0xFFF4FAF3)),
          ),
          if (isRightIcon) icon != null ? 5.margin : const SizedBox.shrink(),
          if (isRightIcon) icon ?? const SizedBox.shrink(),
        ],
      ),
    );
  }
}
