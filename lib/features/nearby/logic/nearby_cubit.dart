import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

import 'nearby_state.dart';

class NearbyCubit extends Cubit<NearbyState> {
  NearbyCubit() : super(const NearbyState());

  // TODO: replace with user location
  static const double targetLat = 30.1459151;
  static const double targetLng = 31.401008;
  static const double proximityThreshold = 50.0;

  double _degreesToRadians(double degrees) => degrees * (math.pi / 180);

  double _calculateDistance(double lat1, double lng1, double lat2, double lng2) {
    const double earthRadius = 6371000;
    double dLat = _degreesToRadians(lat2 - lat1);
    double dLng = _degreesToRadians(lng2 - lng1);

    double a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
            math.cos(_degreesToRadians(lat1)) *
                math.cos(_degreesToRadians(lat2)) *
                math.sin(dLng / 2) *
                math.sin(dLng / 2);

    double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  void checkProximity(Position currentPosition) {
    double distance = _calculateDistance(
      currentPosition.lat as double,
      currentPosition.lng as double,
      targetLat,
      targetLng,
    );

    bool shouldShowButton = distance > proximityThreshold;

    if (state.showLocationButton != shouldShowButton) {
      emit(state.copyWith(showLocationButton: shouldShowButton));
    }
  }

  void updateLastMarker(PointAnnotation? marker) {
    emit(state.copyWith(lastMarker: marker));
  }

  void updateDefaultMarker(PointAnnotation? marker) {
    emit(state.copyWith(defaultMarker: marker));
  }

  bool isTappedDefault(double tapLat, double tapLng, {double tolerance = 0.0005}) {
    return (tapLat - targetLat).abs() < tolerance && (tapLng - targetLng).abs() < tolerance;
  }
}
