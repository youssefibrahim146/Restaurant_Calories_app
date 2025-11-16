import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_state.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item_skeleton.dart';

import '../../../core/shared/meals/models/meal.dart';

class LikedMealsScreen extends StatelessWidget {
  const LikedMealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.likedMeals,
        actionIcon: SvgPicture.asset(
          AppAssets.favorite,
          width: 24,
          height: 24,
          matchTextDirection: true,
        ),
      ),
      body: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          return state.when(
            initial: () => SizedBox.shrink(),
            loading: () => ListView.separated(
              padding: const EdgeInsetsDirectional.all(16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return MealVerticalItemSkeleton();
              },
              separatorBuilder: (context, index) => 12.margin,
            ),
            success: (wishlist) {
              if (wishlist.isEmpty) {
                return Center(
                  child: Text(
                    AppStrings.noMealsFound,
                    style: TextStyles.font16Medium.copyWith(color: ColorsManager.primary),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsetsDirectional.all(16),
                itemBuilder: (context, index) {
                  return MealVerticalItem(
                    meal: wishlist[index].meal,
                    restaurant: wishlist[index].meal.restaurant,
                  );
                },
                separatorBuilder: (context, index) => 12.margin,
                itemCount: wishlist.length,
              );
            },
            error: (message) => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
