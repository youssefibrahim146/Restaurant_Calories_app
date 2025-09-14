import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';

class ChatInput extends StatelessWidget {
  const ChatInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: AppTextFormField(
              hintText: AppStrings.sendamessage,
              borderRadius: 8,
              hintTextColor: const Color(0xFFAFB2AE),
              borderColor: const Color(0xFF8C8C8C),
              keyboardType: TextInputType.text,
            ),
          ),
          4.margin,
          SvgPicture.asset(AppStrings.sendButton, height: 40, width: 40),
        ],
      ),
    );
  }
}
