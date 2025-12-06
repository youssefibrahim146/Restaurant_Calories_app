import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/meals/logic/meals_state.dart';
import 'package:restaurant_calorie/core/shared/meals/logic/user_nearby_meals_cubit.dart';
import 'package:restaurant_calorie/core/shared/meals/logic/user_nearby_meals_state.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/search_filter_widget.dart';
import 'package:restaurant_calorie/features/home/logic/address_cubit.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/categories_list.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/home_list.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/home_list_skeleton.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/offers_slider.dart';
import 'package:restaurant_calorie/features/meals/data/models/meals_arguments.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/shared/profile/logic/profile_state.dart';
import '../../../core/theming/colors.dart';
import '../logic/ads_cubit.dart';
import '../../../core/shared/meals/logic/meals_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final userCubit = context.read<UserCubit>();
    context.read<AddressCubit>().getAddress();
    context.read<AdsCubit>().getAds();
    if (isLoggedInUser) {
      context.read<ProfileCubit>().getProfile();
      context.read<WishlistCubit>().getWishlist();
    }
    context.read<MealsCubit>().getMeals();
    if (userCubit.currentLat != null && userCubit.currentLng != null) {
      context.read<UserNearbyMealsCubit>().getNearbyMeals(
        userCubit.currentLat,
        userCubit.currentLng,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 90),
      children: [
        Row(
          children: [
            BlocBuilder<AddressCubit, String?>(
              builder: (context, state) {
                if (state == null) {
                  return const SizedBox.shrink();
                }
                return Row(
                  children: [
                    SvgPicture.asset(
                      AppAssets.mapPin,
                      width: 18,
                      height: 18,
                      matchTextDirection: true,
                    ),
                    6.margin,
                    Text(state, style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B))),
                  ],
                );
              },
            ),
            // 2.margin,
            // Icon(Icons.keyboard_arrow_down_sharp, color: const Color(0xFF6D6F6B)),
          ],
        ),
        4.margin,
        Row(
          children: [
            Container(
              padding: EdgeInsetsDirectional.all(2),
              decoration: BoxDecoration(color: const Color(0xFFCAE9C9), shape: BoxShape.circle),
              child: Icon(Icons.person_outline, color: ColorsManager.primary),
            ),
            4.margin,
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                return state.when(
                  initial: () => Text(
                    AppStrings.guest,
                    style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
                  ),
                  loading: () => Container(
                    width: 120,
                    height: 16,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(color: Colors.grey),
                    ),
                  ),
                  loaded: (profile) {
                    return Text(
                      profile.data!.username,
                      style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
                    );
                  },
                  error: (message) => Text(
                    AppStrings.guest,
                    style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
                  ),
                );
              },
            ),
            // const Spacer(),
            // IconButton(
            //   onPressed: () => context.pushNamed(Routes.notificationsScreen),
            //   icon: Icon(Icons.notifications_none, size: 24, color: const Color(0xFF6D6F6B)),
            // ),
          ],
        ),
        // 12.margin,
        // SearchFilterWidget(readOnly: true),
        OffersSlider(),
        Text(AppStrings.category, style: TextStyles.font18SemiBold),
        12.margin,
        CategoriesList(),
        16.margin,
        BlocBuilder<MealsCubit, MealsState>(
          builder: (context, state) => state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.trendyMeals, style: TextStyles.font18SemiBold),
                12.margin,
                const HomeListSkeleton(),
              ],
            ),
            success: (meals) {
              if (meals.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppStrings.trendyMeals, style: TextStyles.font18SemiBold),
                      TextButton(
                        onPressed: () => context.pushNamed(
                          Routes.mealsScreen,
                          arguments: MealsArguments(
                            meals: meals,
                            title: AppStrings.trendyMeals,
                            restaurant: null,
                          ),
                        ),
                        child: Text(
                          AppStrings.seeAll,
                          style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                        ),
                      ),
                    ],
                  ),
                  12.margin,
                  HomeList(meals: meals.take(5).toList()),
                ],
              );
            },
            error: (message) => SizedBox.shrink(),
          ),
        ),
        16.margin,
        BlocBuilder<UserNearbyMealsCubit, UserNearbyMealsState>(
          builder: (context, state) {
            return state.when(
              initial: () => SizedBox.shrink(),
              loading: () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.nearby, style: TextStyles.font18SemiBold),
                  12.margin,
                  const HomeListSkeleton(),
                ],
              ),
              success: (meals) {
                if (meals.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppStrings.nearby, style: TextStyles.font18SemiBold),
                        TextButton(
                          onPressed: () => context.pushNamed(
                            Routes.mealsScreen,
                            arguments: MealsArguments(
                              meals: meals,
                              title: AppStrings.nearby,
                              restaurant: null,
                            ),
                          ),
                          child: Text(
                            AppStrings.seeAll,
                            style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                          ),
                        ),
                      ],
                    ),
                    12.margin,
                    HomeList(meals: meals.take(5).toList()),
                  ],
                );
              },
              error: (message) => SizedBox.shrink(),
            );
          },
        ),
      ],
    );
  }
}
