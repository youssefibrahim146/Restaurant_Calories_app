import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/search_filter_widget.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/categories_list.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/home_list.dart';
import 'package:restaurant_calorie/features/home/ui/widgets/offers_slider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/shared/profile/logic/profile_state.dart';
import '../../../core/theming/colors.dart';
import '../../../mock_data/meal.dart';
import '../logic/ads_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // TODO: change later
    // context.read<AdsCubit>().getAds();
    // context.read<ProfileCubit>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    final shuffledMeals = List.of(allMeals)..shuffle();
    return ListView(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 90),
      children: [
        Row(
          children: [
            SvgPicture.asset(AppStrings.mapPin, width: 18, height: 18),
            6.margin,
            Text(
              AppStrings.locationDetails,
              style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
            ),
            2.margin,
            Icon(Icons.keyboard_arrow_down_sharp, color: const Color(0xFF6D6F6B)),
            const Spacer(),
            IconButton(
              onPressed: () => context.pushNamed(Routes.notificationsScreen),
              icon: Icon(Icons.notifications_none, size: 24, color: const Color(0xFF6D6F6B)),
            ),
          ],
        ),
        4.margin,
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(color: const Color(0xFFCAE9C9), shape: BoxShape.circle),
              child: Icon(Icons.person_outline, color: ColorsManager.primary),
            ),
            4.margin,
            // TODO: change later
            // BlocBuilder<ProfileCubit, ProfileState>(
            //   builder: (context, state) {
            //     return state.when(
            //       initial: () => SizedBox.shrink(),
            //       loading: () => Container(
            //         width: 120,
            //         height: 16,
            //         decoration: BoxDecoration(
            //           color: Colors.grey.shade300,
            //           borderRadius: BorderRadius.circular(4),
            //         ),
            //         child: Shimmer.fromColors(
            //           baseColor: Colors.grey.shade300,
            //           highlightColor: Colors.grey.shade100,
            //           child: Container(color: Colors.grey),
            //         ),
            //       ),
            //       loaded: (profile) {
            //         return Text(
            //           profile.data!.username,
            //           style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
            //         );
            //       },
            //       error: (message) => SizedBox.shrink(),
            //     );
            //   },
            // ),
            Text("Khaled", style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725))),
          ],
        ),
        12.margin,
        SearchFilterWidget(readOnly: true),
        12.margin,
        OffersSlider(),
        12.margin,
        Text(AppStrings.category, style: TextStyles.font18SemiBold),
        12.margin,
        CategoriesList(),
        16.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.trendyMeals, style: TextStyles.font18SemiBold),
            TextButton(
              onPressed: () {
                context.pushNamed(
                  Routes.mealsScreen,
                  arguments: (allMeals, AppStrings.trendyMeals, null),
                );
              },
              child: Text(
                AppStrings.seeAll,
                style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
              ),
            ),
          ],
        ),
        12.margin,
        HomeList(meals: allMeals.take(5).toList()),
        16.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.nearby, style: TextStyles.font18SemiBold),
            TextButton(
              onPressed: () {
                context.pushNamed(
                  Routes.mealsScreen,
                  arguments: (allMeals, AppStrings.nearby, null),
                );
              },
              child: Text(
                AppStrings.seeAll,
                style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
              ),
            ),
          ],
        ),
        12.margin,
        HomeList(meals: allMeals.reversed.take(5).toList()),
        16.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.lastOrders, style: TextStyles.font18SemiBold),
            TextButton(
              onPressed: () {
                context.pushNamed(
                  Routes.mealsScreen,
                  arguments: (allMeals, AppStrings.lastOrders, null),
                );
              },
              child: Text(
                AppStrings.seeAll,
                style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
              ),
            ),
          ],
        ),
        12.margin,
        HomeList(meals: shuffledMeals.take(5).toList()),
      ],
    );
  }
}
