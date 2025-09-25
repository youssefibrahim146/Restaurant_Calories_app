import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart' show LocationPermission, Geolocator;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../core/shared/user/logic/user_cubit.dart';
import 'nearby_state.dart';

class NearbyCubit extends Cubit<NearbyState> {
  final UserCubit _userCubit;

  NearbyCubit(this._userCubit) : super(const NearbyState());

  double? get targetLat => _userCubit.currentLat;

  double? get targetLng => _userCubit.currentLng;

  bool get hasTargetLocation => targetLat != null && targetLng != null;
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
    if (!hasTargetLocation) return;
    double distance = _calculateDistance(
      currentPosition.lat as double,
      currentPosition.lng as double,
      targetLat!,
      targetLng!,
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
    if (!hasTargetLocation) return false;
    return (tapLat - targetLat!).abs() < tolerance && (tapLng - targetLng!).abs() < tolerance;
  }

  Future<bool> initDefaultMarker(PointAnnotationManager manager) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever ||
        (permission != LocationPermission.always && permission != LocationPermission.whileInUse)) {
      return false;
    }
    final position = await Geolocator.getCurrentPosition();
    _userCubit.updateLocation(position.latitude, position.longitude);

    final bytes = await AppStrings.myLocation.loadAssetAsUint8List();
    final marker = await manager.create(
      PointAnnotationOptions(
        geometry: Point(coordinates: Position(position.longitude, position.latitude)),
        image: bytes,
        iconSize: 0.2,
        iconAnchor: IconAnchor.BOTTOM,
      ),
    );

    updateDefaultMarker(marker);
    return true;
  }
}
