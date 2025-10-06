// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistItem _$WishlistItemFromJson(Map<String, dynamic> json) => WishlistItem(
  id: json['id'] as String,
  userId: json['userId'] as String,
  mealId: json['mealId'] as String,
  createdAt: json['createdAt'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  meal: Meal.fromJson(json['meal'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WishlistItemToJson(WishlistItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'mealId': instance.mealId,
      'createdAt': instance.createdAt,
      'user': instance.user,
      'meal': instance.meal,
    };
