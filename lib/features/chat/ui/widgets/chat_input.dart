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
      padding: const EdgeInsets.only(bottom: 20, left: 10, right: 10, top: 8),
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
          8.margin,
          SvgPicture.asset(AppStrings.routeSquare, height: 32, width: 32),
        ],
      ),
    );
  }
}
