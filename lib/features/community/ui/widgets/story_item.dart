import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

import '../../../../core/theming/styles.dart';
import '../../../../mock_data/story.dart';

class StoryItem extends StatelessWidget {
  final Story? story;
  final bool addItem;
  final VoidCallback? onStoryTap;

  const StoryItem({super.key, this.story, this.addItem = false, this.onStoryTap});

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
            : GestureDetector(
                onTap: onStoryTap,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorsManager.primary, width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(radius: 30, backgroundImage: AssetImage(story!.imageUrl)),
                ),
              ),
        5.margin,
        Text(
          addItem ? "Add story" : story!.name,
          style: TextStyles.font12.copyWith(color: const Color(0xFF252725)),
        ),
      ],
    );
  }
}
