// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurants_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestaurantsResponse _$RestaurantsResponseFromJson(Map<String, dynamic> json) =>
    RestaurantsResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      restaurantsData: (json['data'] as List<dynamic>?)
          ?.map((e) => Restaurant.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RestaurantsResponseToJson(
  RestaurantsResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.restaurantsData,
};
