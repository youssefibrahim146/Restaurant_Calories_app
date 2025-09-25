import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/shared/restaurants/models/restaurant.dart';

part 'restaurants_state.freezed.dart';

@freezed
class RestaurantsState with _$RestaurantsState {
  const factory RestaurantsState.initial() = _Initial;
  const factory RestaurantsState.loading() = _Loading;
  const factory RestaurantsState.loaded(List<Restaurant> restaurants) = _Loaded;
  const factory RestaurantsState.error(String message) = _Error;
}
