import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../helpers/app_regex.dart';
import '../theming/colors.dart';

class AppTextFormField extends StatefulWidget {
  final String? icon;
  final String? hintText;
  final String? initialValue;
  final bool isPasswordField;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final double borderRadius;
  final Color borderColor;
  final bool readOnly;
  final String? suffixText;
  final bool filled;
  final String? prefixIcon;
  final TextStyle hintStyle;
  const AppTextFormField({
    super.key,
    this.icon,
    this.hintText,
    this.initialValue,
    this.isPasswordField = false,
    this.controller,
    this.validator,
    this.keyboardType,
    this.borderRadius = 10,
    this.borderColor = Colors.white,
    this.readOnly = false,
    this.suffixText,
    this.filled = true,
    this.prefixIcon,
    this.hintStyle = const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF6D6F6B),
    ),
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
      readOnly: widget.readOnly,
      keyboardType: widget.keyboardType,
      cursorColor: ColorsManager.primary,
      controller: widget.controller,
      validator: widget.isPasswordField
          ? (text) {
              if (text == null ||
                  text.isEmpty ||
                  !AppRegex.isPasswordValid(text)) {
                return 'Please enter a valid password';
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
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.all(8),
                child: SvgPicture.asset(
                  widget.prefixIcon!,
                  width: 20,
                  height: 20,
                ),
              )
            : null,
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        hintText: widget.hintText,
        hintStyle: widget.hintStyle,
        suffixIcon: widget.isPasswordField ? passwordIcon() : null,
      ),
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
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(AppStrings.eye),
            )
          : Padding(
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(AppStrings.eyeSlash),
            ),
    );
  }
}
