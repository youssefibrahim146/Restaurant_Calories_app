import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_state.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:restaurant_calorie/features/meal_details/data/models/meal_details_arguments.dart';
import '../helpers/constants.dart';
import '../routing/routes.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';

class MealVerticalItem extends StatelessWidget {
  final Meal meal;
  final Restaurant? restaurant;

  const MealVerticalItem({super.key, required this.meal, this.restaurant});

  @override
  Widget build(BuildContext context) {
    final userCubit = context.read<UserCubit>();

    return GestureDetector(
      onTap: () => context.pushNamed(
        Routes.mealDetailsScreen,
        arguments: MealDetailsArguments(meal: meal, restaurant: restaurant),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            height: 90,
            padding: EdgeInsetsDirectional.all(4),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
            child: Row(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: ImageNetwork(
                        url: meal.imageUrl,
                        width: constraints.maxWidth * 0.3,
                        height: constraints.maxHeight,
                      ),
                    ),
                    if (isLoggedInUser)
                      PositionedDirectional(
                        top: 6,
                        start: 6,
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
                6.margin,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              meal.name,
                              style: TextStyles.font14Medium.copyWith(
                                color: const Color(0xFF252725),
                              ),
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
                              style: TextStyles.font12Medium.copyWith(
                                color: const Color(0xFF6D6F6B),
                              ),
                            ),
                        ],
                      ),
                      4.margin,
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundImage: ImageNetwork.imageProvider(
                              restaurant != null
                                  ? restaurant!.imageUrl ?? ''
                                  : meal.restaurant!.imageUrl ?? '',
                            ),
                          ),
                          4.margin,
                          Expanded(
                            child: Text(
                              restaurant != null ? restaurant!.name : meal.restaurant!.name,
                              style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          buildDistance(
                            userCubit,
                            restaurant != null ? restaurant!.latitude : meal.restaurant!.latitude,
                            restaurant != null ? restaurant!.longitude : meal.restaurant!.longitude,
                          ),
                        ],
                      ),
                      8.margin,
                      if (meal.price != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RichText(
                              text: TextSpan(
                                text: '${meal.price} ',
                                style: TextStyles.font16SemiBold.copyWith(
                                  color: ColorsManager.primary,
                                ),
                                children: [
                                  TextSpan(
                                    text: AppStrings.currency,
                                    style: TextStyles.font12.copyWith(
                                      color: const Color(0xFF6D6F6B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SvgPicture.asset(AppAssets.send, matchTextDirection: true),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildDistance(UserCubit userCubit, double? latitude, double? longitude) {
    if (userCubit.currentLat != null &&
        userCubit.currentLng != null &&
        latitude != null &&
        longitude != null) {
      return Text(
        '${calculateDistance(userCubit.currentLat, userCubit.currentLng, restaurant != null ? restaurant!.latitude : meal.restaurant!.latitude, restaurant != null ? restaurant!.longitude : meal.restaurant!.longitude)!.toStringAsFixed(1)}km away',
        style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
      );
    } else {
      return SizedBox.shrink();
    }
  }
}
