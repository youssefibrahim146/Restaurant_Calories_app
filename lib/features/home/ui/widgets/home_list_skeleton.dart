import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/widgets/meal_horizontal_item_skeleton.dart';

class HomeListSkeleton extends StatelessWidget {
  final int itemCount;

  const HomeListSkeleton({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        itemBuilder: (context, index) => const MealHorizontalItemSkeleton(),
        separatorBuilder: (context, index) => 12.margin,
      ),
    );
  }
}
