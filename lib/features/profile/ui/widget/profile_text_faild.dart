import 'package:flutter/material.dart';

import 'package:restaurant_calorie/core/theming/styles.dart';

class ProfileTextFaild extends StatelessWidget {
  final String hintText;
  final Widget? image;
  final TextEditingController? controller;

  const ProfileTextFaild({
    Key? key,
    required this.hintText,
    this.image,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 37,
      child: TextFormField(
        controller: controller,
        style: TextStyles.font14Regulatr.copyWith(color: Color(0xFF101010)),

        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyles.font12Medium.copyWith(
            fontWeight: FontWeight.w400,
            color: Color(0xFFAFB2AE),
          ),
          filled: false,
          fillColor: Colors.white,
          suffixIcon: image,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 6,
            vertical: 14,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFFAFB2AE), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFFAFB2AE), width: 1.5),
          ),
        ),
      ),
    );
  }
}
