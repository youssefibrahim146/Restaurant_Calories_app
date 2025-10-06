import 'package:json_annotation/json_annotation.dart';

import 'wishlist_item.dart';

part 'add_to_wishlist_response.g.dart';

@JsonSerializable()
class AddToWishlistResponse {
  final String status;
  final String message;
  final WishlistItem? data;

  AddToWishlistResponse({required this.status, required this.message, required this.data});

  factory AddToWishlistResponse.fromJson(Map<String, dynamic> json) =>
      _$AddToWishlistResponseFromJson(json);
}
