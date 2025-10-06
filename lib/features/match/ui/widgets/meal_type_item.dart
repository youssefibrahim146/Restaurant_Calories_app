import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../data/models/meal_type_model.dart';
import '../../logic/match_cubit.dart';
import '../../logic/match_state.dart';

class MealTypeItem extends StatelessWidget {
  final int index;

  const MealTypeItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<MatchCubit, MatchState, bool>(
      selector: (state) => state.mealTypes.contains(mealTypes[index].title),
      builder: (context, isSelected) {
        final mealType = mealTypes[index];
        return GestureDetector(
          onTap: () => context.read<MatchCubit>().toggleMealType(mealType.title),
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? ColorsManager.primary : const Color(0XFFE7E7E6),
              ),
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE4F5E3) : const Color(0xFFE7E7E6),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    isSelected ? mealType.selectedImage : mealType.image,
                    height: 28,
                    width: 28,
                  ),
                ),
                8.margin,
                Text(
                  mealType.title,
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
