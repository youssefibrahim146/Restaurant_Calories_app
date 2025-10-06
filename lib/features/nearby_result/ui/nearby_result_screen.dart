import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item.dart';
import 'package:restaurant_calorie/core/widgets/meal_vertical_item_skeleton.dart';
import 'package:restaurant_calorie/features/nearby_result/data/nearby_result_arguments.dart';
import 'package:restaurant_calorie/features/nearby_result/logic/search_for_nearby_meals_cubit.dart';
import 'package:restaurant_calorie/features/nearby_result/logic/search_for_nearby_meals_state.dart';

class NearbyResultScreen extends StatefulWidget {
  final NearbyResultArguments arguments;

  const NearbyResultScreen({super.key, required this.arguments});

  @override
  State<NearbyResultScreen> createState() => _NearbyResultScreenState();
}

class _NearbyResultScreenState extends State<NearbyResultScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SearchForNearbyMealsCubit>().searchForNearbyMeals(
      widget.arguments.latitude,
      widget.arguments.longitude,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: AppStrings.mealsResult),
      body: BlocBuilder<SearchForNearbyMealsCubit, SearchForNearbyMealsState>(
        builder: (context, state) {
          return state.when(
            initial: () => SizedBox.shrink(),
            loading: () {
              return ListView.separated(
                padding: EdgeInsetsDirectional.all(16),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return MealVerticalItemSkeleton();
                },
                separatorBuilder: (context, index) => 12.margin,
              );
            },
            success: (meals) {
              if (meals.isEmpty) {
                return Center(
                  child: Text(
                    AppStrings.noMealsFound,
                    style: TextStyles.font16Medium.copyWith(color: ColorsManager.primary),
                  ),
                );
              }
              return ListView.separated(
                padding: EdgeInsetsDirectional.all(16),
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  return MealVerticalItem(meal: meals[index], restaurant: meals[index].restaurant);
                },
                separatorBuilder: (context, index) => 12.margin,
              );
            },
            error: (message) => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
