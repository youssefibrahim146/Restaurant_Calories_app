import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

class StoryItemSkeleton extends StatelessWidget {
  const StoryItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Circular avatar shimmer
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey,
          ),
        ),
        5.margin,
        // Name placeholder
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: 60,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ],
    );
  }
}
