import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/restaurants/repo/restaurants_repo.dart';

import 'restaurants_state.dart';

class RestaurantsCubit extends Cubit<RestaurantsState> {
  final RestaurantsRepo _repo;

  RestaurantsCubit(this._repo) : super(RestaurantsState.initial());

  void getRestaurantsByType(String type) async {
    emit(RestaurantsState.loading());
    final response = await _repo.getRestaurantsByType(type);
    response.when(
      success: (data) => emit(RestaurantsState.loaded(data.restaurantsData!)),
      failure: (error) => emit(RestaurantsState.error(error.message!)),
    );
  }
}
