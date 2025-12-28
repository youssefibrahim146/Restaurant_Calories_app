import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_state.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:restaurant_calorie/features/meal_details/data/models/meal_details_arguments.dart';

import '../helpers/constants.dart';
import '../shared/user/logic/user_cubit.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';

class MealHorizontalItem extends StatelessWidget {
  final Meal meal;
  final Restaurant restaurant;

  const MealHorizontalItem({super.key, required this.meal, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final userCubit = context.read<UserCubit>();

    return GestureDetector(
      onTap: () => context.pushNamed(
        Routes.mealDetailsScreen,
        arguments: MealDetailsArguments(meal: meal, restaurant: restaurant),
      ),
      child: Container(
        width: 250,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(8),
                    topLeft: Radius.circular(8),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 120,
                    child: ImageNetwork(url: meal.imageUrl),
                  ),
                ),
                if (meal.price != null)
                  PositionedDirectional(
                    top: 8,
                    start: 8,
                    child: Container(
                      padding: EdgeInsetsDirectional.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: RichText(
                        text: TextSpan(
                          text: '${meal.price} ',
                          style: TextStyles.font16SemiBold.copyWith(color: ColorsManager.primary),
                          children: [
                            TextSpan(
                              text: AppStrings.currency,
                              style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (isLoggedInUser)
                  PositionedDirectional(
                    top: 8,
                    end: 8,
                    child: BlocSelector<WishlistCubit, WishlistState, bool>(
                      selector: (state) {
                        return state.maybeWhen(
                          success: (wishlist) => wishlist.any((item) => item.mealId == meal.id),
                          orElse: () => false,
                        );
                      },
                      builder: (context, isInWishlist) {
                        return GestureDetector(
                          onTap: () {
                            final wishlistCubit = context.read<WishlistCubit>();

                            if (isInWishlist) {
                              final currentWishlist = wishlistCubit.wishlist;
                              final itemId = currentWishlist!
                                  .firstWhere((item) => item.mealId == meal.id)
                                  .id;
                              wishlistCubit.removeFromWishlist(itemId);
                            } else {
                              wishlistCubit.addMealToWishlist(meal);
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.8),
                                  blurRadius: 2,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            padding: const EdgeInsetsDirectional.all(4),
                            child: SvgPicture.asset(
                              isInWishlist ? AppAssets.favorite : AppAssets.heart,
                              matchTextDirection: true,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          meal.name,
                          style: TextStyles.font14SemiBold.copyWith(color: const Color(0xFF252725)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SvgPicture.asset(
                        AppAssets.caloriesIcon,
                        width: 16,
                        height: 16,
                        matchTextDirection: true,
                      ),
                      2.margin,
                      if (meal.calories != null)
                        Text(
                          '${meal.calories} ${AppStrings.kcal}',
                          style: TextStyles.font12Medium.copyWith(color: const Color(0xFF6D6F6B)),
                        ),
                    ],
                  ),
                  4.margin,
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundImage: ImageNetwork.imageProvider(restaurant.imageUrl ?? ''),
                      ),
                      4.margin,
                      Expanded(
                        child: Text(
                          restaurant.name,
                          style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (userCubit.currentLat != null && userCubit.currentLng != null)
                        Text(
                          '${calculateDistance(userCubit.currentLat, userCubit.currentLng, restaurant.latitude, restaurant.longitude)!.toStringAsFixed(1)}${AppStrings.kmAway}',
                          style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
