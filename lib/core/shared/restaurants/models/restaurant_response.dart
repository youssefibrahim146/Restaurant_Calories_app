import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';

part 'restaurant_response.g.dart';

@JsonSerializable()
class RestaurantResponse {
  final String status;
  final String message;
  @JsonKey(name: "data")
  final Restaurant? restaurant;

  RestaurantResponse({required this.status, required this.message, this.restaurant});

  factory RestaurantResponse.fromJson(Map<String, dynamic> json) =>
      _$RestaurantResponseFromJson(json);
}
