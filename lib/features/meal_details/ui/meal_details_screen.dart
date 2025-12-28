import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/font_weight_helper.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:restaurant_calorie/features/meal_details/data/models/meal_details_arguments.dart';
import 'package:restaurant_calorie/features/meal_details/ui/widgets/information_widget.dart';
import 'package:restaurant_calorie/features/meal_details/ui/widgets/ingredient_widget.dart';
import 'package:restaurant_calorie/features/meal_details/ui/widgets/selectable_circles.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/shared/user/logic/user_cubit.dart';
import '../../../core/theming/colors.dart';
import '../../../core/theming/styles.dart';
import '../../../core/widgets/common_app_bar.dart';

class MealDetailsScreen extends StatelessWidget {
  final MealDetailsArguments arguments;

  const MealDetailsScreen({super.key, required this.arguments});

  @override
  Widget build(BuildContext context) {
    final userCubit = context.read<UserCubit>();
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.mealDetails,
        actionIcon: SvgPicture.asset(AppAssets.favorite, matchTextDirection: true),
      ),
      body: ListView(
        padding: EdgeInsetsDirectional.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ImageNetwork(url: arguments.meal.imageUrl, width: double.infinity, height: 150),
          ),
          12.margin,
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundImage: ImageNetwork.imageProvider(
                  arguments.restaurant != null
                      ? arguments.restaurant!.imageUrl ?? ''
                      : arguments.meal.restaurant!.imageUrl ?? '',
                ),
              ),
              4.margin,
              Expanded(
                child: Text(
                  arguments.restaurant != null
                      ? arguments.restaurant!.name
                      : arguments.meal.restaurant!.name,
                  style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              buildDistance(
                userCubit,
                arguments.restaurant != null
                    ? arguments.restaurant!.latitude
                    : arguments.meal.restaurant!.latitude,
                arguments.restaurant != null
                    ? arguments.restaurant!.longitude
                    : arguments.meal.restaurant!.longitude,
              ),
              const Spacer(),
              if (arguments.meal.price != null)
                RichText(
                  text: TextSpan(
                    text: '${arguments.meal.price} ',
                    style: TextStyles.font16SemiBold.copyWith(color: ColorsManager.primary),
                    children: [
                      TextSpan(
                        text: AppStrings.currency,
                        style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          8.margin,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                arguments.meal.name,
                style: TextStyles.font18SemiBold.copyWith(color: const Color(0xFF252725)),
              ),
              SvgPicture.asset(AppAssets.send, height: 30, width: 30, matchTextDirection: true),
            ],
          ),
          12.margin,
          Text(
            AppStrings.ingredients,
            style: TextStyles.font14Medium.copyWith(color: const Color(0xFF252725)),
          ),
          8.margin,
          IngredientWidget(
            ingredient: arguments.meal.ingredients,
            fat: arguments.meal.fat,
            protein: arguments.meal.protein,
            carbs: arguments.meal.carbs,
            veggiesPercentage: arguments.meal.veggiesPct,
          ),
          24.margin,
          InformationWidget(
            duration: arguments.meal.duration,
            howMany: arguments.meal.persons,
            calories: arguments.meal.calories,
          ),
          16.margin,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (arguments.meal.size != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.chooseSize,
                      style: TextStyles.font16Medium.copyWith(color: const Color(0xFF252725)),
                    ),
                    8.margin,
                    SelectableCircles(items: [arguments.meal.size![0]]),
                  ],
                ),
              if (arguments.meal.option != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.singleOrDouble,
                      style: TextStyles.font16Medium.copyWith(color: const Color(0xFF252725)),
                    ),
                    8.margin,
                    SelectableCircles(items: [arguments.meal.option![0]]),
                  ],
                ),
            ],
          ),
          24.margin,
          Container(
            padding: EdgeInsetsDirectional.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFCAE9C9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppAssets.caloriesIcon, matchTextDirection: true),
                    4.margin,
                    Text(
                      AppStrings.totalCalories,
                      style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                    ),
                  ],
                ),
                4.margin,
                if (arguments.meal.calories != null)
                  RichText(
                    text: TextSpan(
                      text: '${arguments.meal.calories} ',
                      style: TextStyles.font16SemiBold.copyWith(color: ColorsManager.primary),
                      children: [
                        TextSpan(
                          text: AppStrings.kcal,
                          style: TextStyles.font14.copyWith(
                            color: const Color(0xFF6D6F6B),
                            fontWeight: FontWeightHelper.regular,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDistance(UserCubit userCubit, double? latitude, double? longitude) {
    if (userCubit.currentLat != null &&
        userCubit.currentLng != null &&
        latitude != null &&
        longitude != null) {
      return Text(
        '${calculateDistance(userCubit.currentLat, userCubit.currentLng, arguments.restaurant != null ? arguments.restaurant!.latitude : arguments.meal.restaurant!.latitude, arguments.restaurant != null ? arguments.restaurant!.longitude : arguments.meal.restaurant!.longitude)!.toStringAsFixed(1)}km away',
        style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
      );
    } else {
      return SizedBox.shrink();
    }
  }
}
