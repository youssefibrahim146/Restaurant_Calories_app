import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

part 'nearby_state.freezed.dart';

@freezed
abstract class NearbyState with _$NearbyState {
  const factory NearbyState({
    @Default(true) bool showLocationButton,
    PointAnnotation? lastMarker,
    PointAnnotation? defaultMarker,
  }) = _NearbyState;
}
