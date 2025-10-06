import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';

part 'match_state.freezed.dart';

@freezed
abstract class MatchState with _$MatchState {
  const factory MatchState({
    required List<String> mealTypes,
    required List<String> customizations,
    required RangeValues calories,
    required RangeValues price,
    List<Meal>? meals,
    @Default(false) bool isLoading,
    String? error,
  }) = _MatchState;
}
