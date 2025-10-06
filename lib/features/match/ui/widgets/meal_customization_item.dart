import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/match/data/models/meal_customization_model.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../logic/match_cubit.dart';
import '../../logic/match_state.dart';

class MealCustomizationItem extends StatelessWidget {
  final int index;

  const MealCustomizationItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<MatchCubit, MatchState, bool>(
      selector: (state) => state.customizations.contains(mealCustomizations[index].title),
      builder: (context, isSelected) {
        final mealCustomization = mealCustomizations[index];

        return GestureDetector(
          onTap: () => context.read<MatchCubit>().toggleCustomization(mealCustomization.title),
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? ColorsManager.primary : const Color(0xFFE7E7E6),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsetsDirectional.all(3),
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? ColorsManager.primary : const Color(0xFF6D6F6B),
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected ? ColorsManager.primary : const Color(0xFF6D6F6B),
                          ),
                        )
                      : null,
                ),
                4.margin,
                Text(
                  mealCustomization.title,
                  style: TextStyles.font14Medium.copyWith(
                    color: isSelected ? ColorsManager.primary : const Color(0xFF6D6F6B),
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
