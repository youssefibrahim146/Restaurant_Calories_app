import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../theming/styles.dart';
import 'app_text_form_field.dart';

class TextFormFieldWithLabel extends StatelessWidget {
  final String label;
  final String? initialValue;
  final TextEditingController? controller;
  final bool validate;

  const TextFormFieldWithLabel({
    super.key,
    required this.label,
    this.controller,
    this.initialValue,
    this.validate = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyles.font16Medium.copyWith(color: Color(0xFF3D3D3C))),
        4.margin,
        SizedBox(
          height: 40,
          child: AppTextFormField(
            initialValue: initialValue,
            controller: controller,
            filled: false,
            borderRadius: 4,
            borderColor: const Color(0xFFAFB2AE),
            validator: validate
                ? (value) {
                    if (value!.isEmpty) {
                      return 'Please enter a valid value';
                    }
                    return null;
                  }
                : null,
          ),
        ),
      ],
    );
  }
}
