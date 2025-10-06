import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/wishlist_item.dart';

part 'wishlist_state.freezed.dart';

@freezed
class WishlistState with _$WishlistState{
  const factory WishlistState.initial() = _Initial;
  const factory WishlistState.loading() = _Loading;
  const factory WishlistState.success(List<WishlistItem> items) = _Success;
  const factory WishlistState.error(String message) = _Error;
}