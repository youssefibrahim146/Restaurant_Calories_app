import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/mapbox_search_response.dart';

part 'location_search_state.freezed.dart';

@freezed
class LocationSearchState with _$LocationSearchState {
  const factory LocationSearchState.initial() = _Initialg;
  const factory LocationSearchState.loading() = _Loading;
  const factory LocationSearchState.success(List<MapboxFeature> features) = _Success;
  const factory LocationSearchState.error(String message) = Error;
}