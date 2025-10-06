import 'package:json_annotation/json_annotation.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

part 'wishlist_item.g.dart';

@JsonSerializable()
class WishlistItem {
  final String id;
  final String userId;
  final String mealId;
  final String createdAt;
  final User user;
  final Meal meal;

  WishlistItem({
    required this.id,
    required this.userId,
    required this.mealId,
    required this.createdAt,
    required this.user,
    required this.meal,
  });

  factory WishlistItem.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemFromJson(json);
}