import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/filter_result/logic/filter_result_state.dart';

import '../../../../core/helpers/constants.dart';
import '../../../../core/theming/styles.dart';
import '../../logic/filter_result_cubit.dart';

class MealTypeFilterWidget extends StatelessWidget {
  final String title;

  const MealTypeFilterWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<FilterResultCubit, FilterResultState, bool>(
      selector: (state) => state.selectedCategories.contains(title),
      builder: (context, isSelected) {
        return GestureDetector(
          onTap: () => context.read<FilterResultCubit>().toggleCategory(title),
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF306C30) : null,
              borderRadius: BorderRadius.circular(8),
              border: isSelected ? null : Border.all(color: const Color(0xFFAFB2AE)),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  title == 'Luxury Restaurants'
                      ? AppAssets.forkKnife
                      : title == 'Fast Food'
                      ? AppAssets.hamburger
                      : AppAssets.coffee,
                  colorFilter: ColorFilter.mode(
                    isSelected ? const Color(0xFFF4FAF3) : const Color(0xFFAFB2AE),
                    BlendMode.srcIn,
                  ),
                  width: 20,
                  height: 20,
                  matchTextDirection: true,
                ),
                4.margin,
                Text(
                  title,
                  style: TextStyles.font14Medium.copyWith(
                    color: isSelected ? const Color(0xFFF4FAF3) : const Color(0xFFAFB2AE),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
