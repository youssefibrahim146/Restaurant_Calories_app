import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/home/data/models/restaurant.dart';

part 'ads_response.g.dart';

@JsonSerializable()
class AdsResponse {
  final String status;
  final String message;
  final List<Ad> data;

  AdsResponse({required this.status, required this.message, required this.data});

  factory AdsResponse.fromJson(Map<String, dynamic> json) => _$AdsResponseFromJson(json);
}

@JsonSerializable()
class Ad {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String startDate;
  final String endDate;
  final String restaurantId;
  final Restaurant restaurant;

  Ad({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.restaurantId,
    required this.restaurant,
  });

  factory Ad.fromJson(Map<String, dynamic> json) => _$AdFromJson(json);
}
