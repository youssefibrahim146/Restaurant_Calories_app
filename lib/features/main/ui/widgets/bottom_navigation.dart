import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/bottom_navigation_cubit.dart';
import 'bottom_navigation_item.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavigationCubit, int>(
      builder: (context, currentIndex) {
        final cubit = context.read<BottomNavigationCubit>();
        return Container(
          height: 60,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF9ED79E)),
            borderRadius: BorderRadius.circular(50),
            color: const Color(0xFFCAE9C9),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: cubit.bottomNavigationBarItems.map((item) {
              return Flexible(
                child: BottomNavigationItem(
                  currentIndex: currentIndex,
                  item: item,
                  onTap: () => cubit.navigateToTab(item.$1),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
