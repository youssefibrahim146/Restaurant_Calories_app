import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant.g.dart';

@JsonSerializable()
class Restaurant {
  final String id;
  final String name;
  final String location;
  final String type;
  final double distance;
  final double rating;

  Restaurant({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.distance,
    required this.rating,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => _$RestaurantFromJson(json);
}
