// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../helpers/app_regex.dart';
import '../theming/colors.dart';

class AppTextFormField extends StatefulWidget {
  final String? icon;
  final String hintText;
  final String? initialValue;
  final bool isPasswordField;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool filled;

  const AppTextFormField({
    Key? key,
    this.icon,
    required this.hintText,
    this.initialValue,
    this.isPasswordField = false,
    this.controller,
    this.validator,
    this.filled = true,
  }) : super(key: key);

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  final InputBorder border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: Colors.white),
  );

  late bool isVisible = widget.isPasswordField;

  @override
  void initState() {
    if (widget.initialValue != null) {
      widget.controller?.text = widget.initialValue!;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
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
        fillColor: Colors.white,
        filled: true,
        prefixIcon: widget.icon != null
            ? Padding(
                padding: const EdgeInsets.all(8),
                child: SvgPicture.asset(widget.icon!),
              )
            : null,
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        hintText: widget.hintText,
        hintStyle: TextStyles.font14Medium.copyWith(
          color: const Color(0xFF6D6F6B),
        ),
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
