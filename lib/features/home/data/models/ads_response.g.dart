// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ads_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdsResponse _$AdsResponseFromJson(Map<String, dynamic> json) => AdsResponse(
  status: json['status'] as String,
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => Ad.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AdsResponseToJson(AdsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

Ad _$AdFromJson(Map<String, dynamic> json) => Ad(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  imageUrl: json['imageUrl'] as String,
  startDate: json['startDate'] as String,
  endDate: json['endDate'] as String,
  restaurantId: json['restaurantId'] as String,
  restaurant: Restaurant.fromJson(json['restaurant'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AdToJson(Ad instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'imageUrl': instance.imageUrl,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'restaurantId': instance.restaurantId,
  'restaurant': instance.restaurant,
};
