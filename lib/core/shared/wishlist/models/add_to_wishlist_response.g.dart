// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_to_wishlist_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddToWishlistResponse _$AddToWishlistResponseFromJson(
  Map<String, dynamic> json,
) => AddToWishlistResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: json['data'] == null
      ? null
      : WishlistItem.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AddToWishlistResponseToJson(
  AddToWishlistResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
