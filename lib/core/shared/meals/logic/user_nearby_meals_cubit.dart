import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/meals/repo/meals_repo.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

import '../../user/logic/user_cubit.dart';
import 'user_nearby_meals_state.dart';

class UserNearbyMealsCubit extends Cubit<UserNearbyMealsState> {
  final MealsRepo _repo;
  final UserCubit _userCubit;

  UserNearbyMealsCubit(this._repo, this._userCubit) : super(UserNearbyMealsState.initial());

  List<Meal>? nearbyMeals;

  void getNearbyMeals(double? latitude, double? longitude, {double? maxDistance = 5}) async {
    if (nearbyMeals != null) {
      emit(UserNearbyMealsState.success(nearbyMeals!));
      return;
    }

    emit(UserNearbyMealsState.loading());
    latitude ??= _userCubit.currentLat;
    longitude ??= _userCubit.currentLng;

    if (latitude == null || longitude == null) {
      emit(UserNearbyMealsState.error(AppStrings.locationNotFound));
    }

    final response = await _repo.getNearbyMeals(latitude!, longitude!, maxDistance);
    response.when(
      success: (data) {
        nearbyMeals = data.mealsData;
        emit(UserNearbyMealsState.success(data.mealsData!));
      },
      failure: (error) => emit(UserNearbyMealsState.error(error.message!)),
    );
  }

  Set<Restaurant> getRestaurantsFromMeals(List<Meal>? meals) {
    final Set<Restaurant> restaurants = <Restaurant>{};
    if (meals != null) {
      for (var meal in meals) {
        if (meal.restaurant != null &&
            meal.restaurant!.latitude != null &&
            meal.restaurant!.longitude != null) {
          restaurants.add(meal.restaurant!);
        }
      }
    }
    return restaurants;
  }
}
