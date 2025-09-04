import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class TextReviewWidget extends StatelessWidget {
  const TextReviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: 5,
      decoration: InputDecoration(
        hintText:
            "Tried the McDonald's cheeseburger again and honestly — it hits every time. Soft bun, juicy patty, just the right amount of cheese and pickles. It’s not gourmet, but for the price and speed, it's a solid bite |",
        hintStyle: TextStyles.font12regular.copyWith(color: Color(0xFF454644)),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE7E7E6)),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE7E7E6)),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
