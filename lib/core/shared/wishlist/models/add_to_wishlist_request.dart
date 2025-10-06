import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_to_wishlist_request.g.dart';

@JsonSerializable()
class AddToWishlistRequest {
  final String mealId;

  AddToWishlistRequest({required this.mealId});

  Map<String, dynamic> toJson() => _$AddToWishlistRequestToJson(this);
}