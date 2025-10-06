import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../helpers/app_regex.dart';
import '../theming/colors.dart';

class AppTextFormField extends StatefulWidget {
  final String? icon;
  final Widget? iconWidget;
  final String? hintText;
  final String? initialValue;
  final bool isPasswordField;
  final bool isConfirmPasswordField;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final double borderRadius;
  final Color borderColor;
  final bool readOnly;
  final String? suffixText;
  final bool filled;
  final Color hintTextColor;
  final VoidCallback? onTap;
  final void Function(String value)? onFieldSubmitted;
  final bool autofocus;
  final void Function(String value)? onChanged;

  const AppTextFormField({
    super.key,
    this.icon,
    this.hintText,
    this.initialValue,
    this.isPasswordField = false,
    this.isConfirmPasswordField = false,
    this.controller,
    this.validator,
    this.keyboardType,
    this.borderRadius = 10,
    this.borderColor = Colors.white,
    this.readOnly = false,
    this.suffixText,
    this.filled = true,
    this.iconWidget,
    this.hintTextColor = const Color(0xFF6D6F6B),
    this.onTap,
    this.onFieldSubmitted,
    this.autofocus = false,
    this.onChanged,
  });

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  late InputBorder border;

  late bool isVisible = widget.isPasswordField;

  @override
  void initState() {
    border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(color: widget.borderColor),
    );
    if (widget.initialValue != null) {
      widget.controller?.text = widget.initialValue!;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: widget.autofocus,
      onTap: widget.onTap,
      readOnly: widget.readOnly,
      keyboardType: widget.keyboardType,
      cursorColor: ColorsManager.primary,
      controller: widget.controller,
      validator: widget.isPasswordField && !widget.isConfirmPasswordField
          ? (text) {
              if (text == null || text.isEmpty || !AppRegex.isPasswordValid(text)) {
                return AppStrings.pleaseEnterAValidPassword;
              }
              return null;
            }
          : widget.validator,
      obscureText: isVisible,
      style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
      decoration: InputDecoration(
        isDense: true,
        suffixText: widget.suffixText,
        fillColor: Colors.white,
        filled: widget.filled,
        prefixIcon: widget.icon != null
            ? Padding(
                padding: const EdgeInsetsDirectional.all(8),
                child: SvgPicture.asset(widget.icon!, matchTextDirection: true),
              )
            : widget.iconWidget,
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        hintText: widget.hintText,
        hintStyle: TextStyles.font14Medium.copyWith(color: widget.hintTextColor),
        suffixIcon: widget.isPasswordField ? passwordIcon() : null,
      ),
      onFieldSubmitted: widget.onFieldSubmitted,
      onChanged: widget.onChanged,
    );
  }

  Widget passwordIcon() {
    return GestureDetector(
      onTap: () {
        setState(() {
          isVisible = !isVisible;
        });
      },
      child: isVisible
          ? Padding(
              padding: const EdgeInsetsDirectional.all(8),
              child: SvgPicture.asset(AppAssets.eye, matchTextDirection: true),
            )
          : Padding(
              padding: const EdgeInsetsDirectional.all(8),
              child: SvgPicture.asset(AppAssets.eyeSlash, matchTextDirection: true),
            ),
    );
  }
}
