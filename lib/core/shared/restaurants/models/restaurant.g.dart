// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Restaurant _$RestaurantFromJson(Map<String, dynamic> json) => Restaurant(
  id: json['id'] as String,
  name: json['name'] as String,
  longitude: (json['longitude'] as num?)?.toDouble(),
  latitude: (json['latitude'] as num?)?.toDouble(),
  type: $enumDecodeNullable(_$RestaurantTypeEnumMap, json['type']),
  rating: (json['rating'] as num).toDouble(),
  imageUrl: json['imageUrl'] as String?,
  meals: (json['meals'] as List<dynamic>?)
      ?.map((e) => Meal.fromJson(e as Map<String, dynamic>))
      .toList(),
  reviews: (json['reviews'] as List<dynamic>?)
      ?.map((e) => Review.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RestaurantToJson(Restaurant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'type': _$RestaurantTypeEnumMap[instance.type],
      'rating': instance.rating,
      'imageUrl': instance.imageUrl,
      'meals': instance.meals,
      'reviews': instance.reviews,
    };

const _$RestaurantTypeEnumMap = {
  RestaurantType.luxury: 'LUXURY',
  RestaurantType.fastFood: 'FAST_FOOD',
  RestaurantType.coffeeShop: 'COFFEE_SHOP',
};
