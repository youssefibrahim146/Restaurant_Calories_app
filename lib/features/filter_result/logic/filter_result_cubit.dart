import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../mock_data/meal.dart';
import 'filter_result_state.dart';

class FilterResultCubit extends Cubit<FilterResultState> {
  FilterResultCubit()
    : super(
        FilterResultState(
          selectedCategories: {"Luxury Restaurants", "Fast Food", "Coffee Shops"},
          filteredMeals: fastFoodMeals,
        ),
      );

  final Map<String, List<Meal>> _mealCategories = {
    "Luxury Restaurants": luxuryMeals,
    "Fast Food": fastFoodMeals,
    "Coffee Shops": coffeeMeals,
  };

  void toggleCategory(String category) {
    final current = Set<String>.from(state.selectedCategories);

    if (current.contains(category)) {
      if (current.length == 1) return;
      current.remove(category);
    } else {
      current.add(category);
    }

    emit(state.copyWith(selectedCategories: current, filteredMeals: _filterMeals(current)));
  }

  List<Meal> _filterMeals(Set<String> categories) {
    return categories.expand<Meal>((cat) => _mealCategories[cat] ?? []).toList();
  }
}
