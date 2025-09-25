import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

part 'restaurants_response.g.dart';

@JsonSerializable()
class RestaurantsResponse {
  final String status;
  final String message;
  @JsonKey(name: "data")
  final List<Restaurant>? restaurantsData;

  RestaurantsResponse({required this.status, required this.message, this.restaurantsData});

  factory RestaurantsResponse.fromJson(Map<String, dynamic> json) =>
      _$RestaurantsResponseFromJson(json);
}
