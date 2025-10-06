import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/features/filter_result/ui/filter_result_screen.dart';
import 'package:restaurant_calorie/features/match/data/models/meal_customization_model.dart';
import 'package:restaurant_calorie/features/match/data/models/meal_type_model.dart';
import 'package:restaurant_calorie/features/match/logic/match_cubit.dart';
import 'package:restaurant_calorie/features/match/logic/match_state.dart';
import 'package:restaurant_calorie/features/match/ui/widgets/meal_customization_item.dart';
import 'package:restaurant_calorie/features/match/ui/widgets/meal_type_item.dart';
import 'package:restaurant_calorie/features/match/ui/widgets/range_filter.dart';
import 'package:restaurant_calorie/features/match/ui/widgets/section_header.dart';
import 'package:restaurant_calorie/features/match/ui/widgets/selectable_wrap_list.dart';

class MatchScreen extends StatelessWidget {
  const MatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 90),
      children: [
        Text(
          AppStrings.justFindWhatYouNeed,
          style: TextStyles.font18SemiBold.copyWith(color: const Color(0xFF252725)),
        ),
        12.margin,
        SectionHeader(icon: AppAssets.bowlSteam, title: AppStrings.mealType),
        8.margin,
        SelectableWrapList(
          itemCount: mealTypes.length,
          itemBuilder: (i) => MealTypeItem(index: i),
        ),
        16.margin,
        SectionHeader(icon: AppAssets.filterTick, title: AppStrings.customizeYourMeal),
        8.margin,
        SelectableWrapList(
          itemCount: mealCustomizations.length,
          itemBuilder: (i) => MealCustomizationItem(index: i),
        ),
        16.margin,
        SectionHeader(icon: AppAssets.caloriesBorder, title: AppStrings.calories),
        8.margin,
        BlocBuilder<MatchCubit, MatchState>(
          builder: (context, state) {
            final cubit = context.read<MatchCubit>();
            return RangeFilter(
              values: state.calories,
              min: 0,
              max: 5000,
              divisions: 50,
              minController: cubit.minCaloriesController,
              maxController: cubit.maxCaloriesController,
              onChanged: cubit.updateCalories,
              suffix: AppStrings.kcal,
            );
          },
        ),
        // 16.margin,
        // SectionHeader(icon: AppStrings.dollarCircle, title: 'Price'),
        // 8.margin,
        // BlocBuilder<MatchCubit, MatchState>(
        //   builder: (context, state) {
        //     final cubit = context.read<MatchCubit>();
        //     return RangeFilter(
        //       values: state.price,
        //       min: 0,
        //       max: 1000,
        //       minController: cubit.minPriceController,
        //       maxController: cubit.maxPriceController,
        //       onChanged: cubit.updatePrice,
        //       suffix: AppStrings.currency,
        //     );
        //   },
        // ),
        16.margin,
        SectionHeader(icon: AppAssets.forkKnife, title: AppStrings.restaurantName),
        8.margin,
        AppTextFormField(
          controller: context.read<MatchCubit>().restaurantNameController,
          keyboardType: TextInputType.text,
          borderRadius: 8,
          borderColor: const Color(0XFFE7E7E6),
        ),
        24.margin,
        AppButton(
          buttonText: AppStrings.showResult,
          icon: SvgPicture.asset(AppAssets.arrowRight, matchTextDirection: true,),
          buttonWidth: MediaQuery.of(context).size.width,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) {
                  return MultiBlocProvider(
                    providers: [
                      BlocProvider.value(value: context.read<MatchCubit>()),
                      BlocProvider.value(value: context.read<UserCubit>()),
                    ],
                    child: FilterResultScreen(),
                  );
                },
              ),
            );
            // context.pushNamed(Routes.filterResultScreen);
          },
        ),
        // Row(
        //   children: [
        // Expanded(
        //   child: AppButton(
        //     buttonText: 'Save filter',
        //     borderColor: ColorsManager.primary,
        //     backgroundColor: const Color(0xFFFBFBFB),
        //     textStyle: TextStyles.font18Medium.copyWith(color: ColorsManager.primary),
        //     onPressed: () {},
        //   ),
        // ),
        // 15.margin,
        // Expanded(
        //   child: AppButton(
        //     buttonText: 'Show Result',
        //     icon: SvgPicture.asset(AppStrings.arrowRight),
        //     onPressed: () {
        //       context.pushNamed(Routes.filterResultScreen);
        //     },
        //   ),
        // ),
        // ],
        // ),
      ],
    );
  }
}
