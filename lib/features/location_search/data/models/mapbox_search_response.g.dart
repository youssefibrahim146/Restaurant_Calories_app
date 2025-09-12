// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mapbox_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MapboxSearchResponse _$MapboxSearchResponseFromJson(
  Map<String, dynamic> json,
) => MapboxSearchResponse(
  type: json['type'] as String,
  query: (json['query'] as List<dynamic>).map((e) => e as String).toList(),
  features: (json['features'] as List<dynamic>)
      .map((e) => MapboxFeature.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MapboxSearchResponseToJson(
  MapboxSearchResponse instance,
) => <String, dynamic>{
  'type': instance.type,
  'query': instance.query,
  'features': instance.features,
};

MapboxFeature _$MapboxFeatureFromJson(Map<String, dynamic> json) =>
    MapboxFeature(
      id: json['id'] as String,
      type: json['type'] as String,
      placeType: (json['place_type'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      relevance: (json['relevance'] as num).toDouble(),
      properties: json['properties'] as Map<String, dynamic>?,
      text: json['text'] as String,
      placeName: json['place_name'] as String,
      bbox: (json['bbox'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      center: (json['center'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      geometry: MapboxGeometry.fromJson(
        json['geometry'] as Map<String, dynamic>,
      ),
      context: (json['context'] as List<dynamic>?)
          ?.map((e) => MapboxContext.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MapboxFeatureToJson(MapboxFeature instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'place_type': instance.placeType,
      'relevance': instance.relevance,
      'properties': instance.properties,
      'text': instance.text,
      'place_name': instance.placeName,
      'bbox': instance.bbox,
      'center': instance.center,
      'geometry': instance.geometry,
      'context': instance.context,
    };

MapboxGeometry _$MapboxGeometryFromJson(Map<String, dynamic> json) =>
    MapboxGeometry(
      type: json['type'] as String,
      coordinates: (json['coordinates'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$MapboxGeometryToJson(MapboxGeometry instance) =>
    <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
    };

MapboxContext _$MapboxContextFromJson(Map<String, dynamic> json) =>
    MapboxContext(
      id: json['id'] as String,
      mapboxId: json['mapbox_id'] as String?,
      wikidata: json['wikidata'] as String?,
      shortCode: json['short_code'] as String?,
      text: json['text'] as String,
    );

Map<String, dynamic> _$MapboxContextToJson(MapboxContext instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mapbox_id': instance.mapboxId,
      'wikidata': instance.wikidata,
      'short_code': instance.shortCode,
      'text': instance.text,
    };
