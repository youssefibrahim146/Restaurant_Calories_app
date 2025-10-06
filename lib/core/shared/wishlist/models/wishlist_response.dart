import 'package:json_annotation/json_annotation.dart';

import 'wishlist_item.dart';

part 'wishlist_response.g.dart';

@JsonSerializable()
class WishlistResponse {
  final String status;
  final String message;
  final List<WishlistItem>? data;

  WishlistResponse({required this.status, required this.message, required this.data});

  factory WishlistResponse.fromJson(Map<String, dynamic> json) => _$WishlistResponseFromJson(json);
}
