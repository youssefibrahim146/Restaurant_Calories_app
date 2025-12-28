import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_type.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';

part 'restaurant.g.dart';

@JsonSerializable()
class Restaurant {
  final String id;
  final String name;
  final double? longitude;
  final double? latitude;
  final RestaurantType? type;
  final double rating;
  final String? imageUrl;
  List<Meal>? meals;
  List<Review>? reviews;

  Restaurant({
    required this.id,
    required this.name,
    required this.longitude,
    required this.latitude,
    required this.type,
    required this.rating,
    required this.imageUrl,
    this.meals,
    this.reviews,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => _$RestaurantFromJson(json);

  Restaurant copyWith({
    String? id,
    String? name,
    double? longitude,
    double? latitude,
    RestaurantType? type,
    double? rating,
    String? imageUrl,
    List<Meal>? meals,
    List<Review>? reviews,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      type: type ?? this.type,
      rating: rating ?? this.rating,
      imageUrl: imageUrl ?? this.imageUrl,
      meals: meals ?? this.meals,
      reviews: reviews ?? this.reviews,
    );
  }
}
