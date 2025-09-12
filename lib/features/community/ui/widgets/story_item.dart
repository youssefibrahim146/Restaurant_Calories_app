import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

import '../../../../core/theming/styles.dart';

class StoryItem extends StatelessWidget {
  final String? name;
  final String? imageUrl;
  final bool addItem;

  const StoryItem({super.key, required this.name, this.imageUrl, this.addItem = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        addItem
            ? CircleAvatar(
                radius: 30,
                backgroundColor: const Color(0xFF234424),
                child: Center(child: Icon(Icons.add, color: const Color(0xFFF4FAF3), size: 25)),
              )
            : Container(
                decoration: BoxDecoration(
                  border: Border.all(color: ColorsManager.primary, width: 2),
                  shape: BoxShape.circle
                ),
                child: CircleAvatar(radius: 30, backgroundImage: AssetImage(imageUrl!)),
              ),
        5.margin,
        Text(
          addItem ? "Add story" : name!,
          style: TextStyles.font12.copyWith(color: const Color(0xFF252725)),
        ),
      ],
    );
  }
}
