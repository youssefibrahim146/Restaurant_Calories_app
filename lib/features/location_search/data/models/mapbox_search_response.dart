import 'package:freezed_annotation/freezed_annotation.dart';

part 'mapbox_search_response.g.dart';

@JsonSerializable()
class MapboxSearchResponse {
  final String type;
  final List<String> query;
  final List<MapboxFeature> features;

  MapboxSearchResponse({required this.type, required this.query, required this.features});

  factory MapboxSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$MapboxSearchResponseFromJson(json);
}

@JsonSerializable()
class MapboxFeature {
  final String id;
  final String type;
  @JsonKey(name: "place_type")
  final List<String> placeType;
  final double relevance;
  final Map<String, dynamic>? properties;
  final String text;
  @JsonKey(name: "place_name")
  final String placeName;
  final List<double>? bbox;
  final List<double> center;
  final MapboxGeometry geometry;
  final List<MapboxContext>? context;

  MapboxFeature({
    required this.id,
    required this.type,
    required this.placeType,
    required this.relevance,
    this.properties,
    required this.text,
    required this.placeName,
    this.bbox,
    required this.center,
    required this.geometry,
    this.context,
  });

  factory MapboxFeature.fromJson(Map<String, dynamic> json) => _$MapboxFeatureFromJson(json);

  double get lat => center[1];

  double get lng => center[0];
}

@JsonSerializable()
class MapboxGeometry {
  final String type;
  final List<double> coordinates;

  MapboxGeometry({required this.type, required this.coordinates});

  factory MapboxGeometry.fromJson(Map<String, dynamic> json) => _$MapboxGeometryFromJson(json);

  Map<String, dynamic> toJson() => _$MapboxGeometryToJson(this);
}

@JsonSerializable()
class MapboxContext {
  final String id;

  @JsonKey(name: "mapbox_id")
  final String? mapboxId;

  final String? wikidata;

  @JsonKey(name: "short_code")
  final String? shortCode;

  final String text;

  MapboxContext({
    required this.id,
    this.mapboxId,
    this.wikidata,
    this.shortCode,
    required this.text,
  });

  factory MapboxContext.fromJson(Map<String, dynamic> json) => _$MapboxContextFromJson(json);

  Map<String, dynamic> toJson() => _$MapboxContextToJson(this);
}
