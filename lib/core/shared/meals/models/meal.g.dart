// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Meal _$MealFromJson(Map<String, dynamic> json) => Meal(
  id: json['id'] as String,
  name: json['name'] as String,
  calories: (json['calories'] as num?)?.toDouble(),
  price: (json['price'] as num?)?.toDouble(),
  ingredients: json['ingredients'] as String?,
  fat: (json['fat'] as num?)?.toDouble(),
  protein: (json['protein'] as num?)?.toDouble(),
  carbs: (json['carbs'] as num?)?.toDouble(),
  veggiesPct: (json['veggiesPct'] as num?)?.toDouble(),
  duration: (json['duration'] as num?)?.toInt(),
  persons: (json['persons'] as num?)?.toInt(),
  imageUrl: json['imageUrl'] as String,
  restaurantId: json['restaurantId'] as String,
  restaurant: json['restaurant'] == null
      ? null
      : Restaurant.fromJson(json['restaurant'] as Map<String, dynamic>),
  size: json['size'] as String?,
  option: json['option'] as String?,
);

Map<String, dynamic> _$MealToJson(Meal instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'calories': instance.calories,
  'price': instance.price,
  'ingredients': instance.ingredients,
  'fat': instance.fat,
  'protein': instance.protein,
  'carbs': instance.carbs,
  'veggiesPct': instance.veggiesPct,
  'duration': instance.duration,
  'persons': instance.persons,
  'imageUrl': instance.imageUrl,
  'restaurantId': instance.restaurantId,
  'restaurant': instance.restaurant,
  'size': instance.size,
  'option': instance.option,
};
