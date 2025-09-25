import 'package:freezed_annotation/freezed_annotation.dart';

import 'meal.dart';

part 'meals_response.g.dart';

@JsonSerializable()
class MealsResponse {
  final String status;
  final String message;
  @JsonKey(name: 'data')
  final List<Meal>? mealsData;

  MealsResponse({required this.status, required this.message,  this.mealsData});

  factory MealsResponse.fromJson(Map<String, dynamic> json) => _$MealsResponseFromJson(json);
}
