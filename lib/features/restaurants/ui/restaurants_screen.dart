import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_type.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/restaurant_item_skeleton.dart';
import 'package:restaurant_calorie/features/restaurants/logic/restaurants_cubit.dart';
import 'package:restaurant_calorie/features/restaurants/logic/restaurants_state.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../core/widgets/restaurant_item.dart';

class RestaurantsScreen extends StatefulWidget {
  final RestaurantType type;

  const RestaurantsScreen({super.key, required this.type});

  @override
  State<RestaurantsScreen> createState() => _RestaurantsScreenState();
}

class _RestaurantsScreenState extends State<RestaurantsScreen> {
  String get title {
    switch (widget.type) {
      case RestaurantType.coffeeShop:
        return AppStrings.coffeeShops;
      case RestaurantType.fastFood:
        return AppStrings.fastFood;
      case RestaurantType.luxury:
        return AppStrings.luxury;
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<RestaurantsCubit>().getRestaurantsByType(widget.type.toJson());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: title,
        actionIcon: SvgPicture.asset(
          title == AppStrings.luxury
              ? AppAssets.forkKnife
              : title == AppStrings.fastFood
              ? AppAssets.hamburger
              : AppAssets.coffee,
          colorFilter: ColorFilter.mode(const Color(0xFF234424), BlendMode.srcIn),
          width: 24,
          height: 24, matchTextDirection: true,
        ),
      ),
      body: BlocBuilder<RestaurantsCubit, RestaurantsState>(
        builder: (context, state) {
          return state.when(
            initial: () => SizedBox.shrink(),
            loading: () {
              return ListView.separated(
                padding: EdgeInsetsDirectional.all(16),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return RestaurantItemSkeleton();
                },
                separatorBuilder: (context, index) => 12.margin,
              );
            },
            loaded: (restaurants) {
              if (restaurants.isEmpty) {
                return Center(
                  child: Text(
                    AppStrings.noRestaurantsFound,
                    style: TextStyles.font16Medium.copyWith(color: ColorsManager.primary),
                  ),
                );
              }
              return ListView.separated(
                padding: EdgeInsetsDirectional.all(16),
                itemCount: restaurants.length,
                itemBuilder: (context, index) {
                  return RestaurantItem(restaurant: restaurants[index]);
                },
                separatorBuilder: (context, index) => 12.margin,
              );
            },
            error: (message) => Center(
              child: Text(
                AppStrings.noRestaurantsFound,
                style: TextStyles.font16Medium.copyWith(color: ColorsManager.primary),
              ),
            ),
          );
        },
      ),
    );
  }
}
