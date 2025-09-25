import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/filter_result/logic/filter_result_cubit.dart';
import 'package:restaurant_calorie/features/filter_result/ui/widgets/meal_type_filter_widget.dart';

import '../../../core/widgets/heda_widget.dart';
import '../../../core/widgets/meal_vertical_item.dart';
import '../logic/filter_result_state.dart';

final categories = ["Luxury Restaurants", "Fast Food", "Coffee Shops"];

class FilterResultScreen extends StatelessWidget {
  const FilterResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: 'Meals', actionIcon: SvgPicture.asset(AppStrings.repeatCircle)),
      body: ListView(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories
                  .map(
                    (category) => Row(
                      children: [
                        MealTypeFilterWidget(title: category),
                        8.margin,
                      ],
                    ),
                  )
                  .toList(),
            ),
          ),
          12.margin,
          BlocBuilder<FilterResultCubit, FilterResultState>(
            builder: (context, state) {
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  return MealVerticalItem(
                    meal: state.filteredMeals[index],
                    restaurant: state.filteredMeals[index].restaurant!,
                  );
                },
                separatorBuilder: (context, index) => 12.margin,
                itemCount: state.filteredMeals.length,
              );
            },
          ),
        ],
      ),
      // body: _buildNoResults(),
    );
  }

  Widget _buildNoResults() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 150, height: 150, child: Lottie.asset(AppStrings.noResults)),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'Sorry!\n',
                      style: TextStyles.font12Medium.copyWith(color: const Color(0xFF6D6F6B)),
                      children: [
                        TextSpan(
                          text: 'no results ',
                          style: TextStyles.font16SemiBold.copyWith(color: const Color(0xFFFF4141)),
                        ),
                        TextSpan(text: 'match your search.'),
                      ],
                    ),
                  ),
                  100.margin,
                ],
              ),
            ),
          ),
          HedaWidget(),
        ],
      ),
    );
  }
}
