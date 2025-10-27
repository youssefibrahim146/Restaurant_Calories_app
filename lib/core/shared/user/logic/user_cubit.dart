import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../../../helpers/constants.dart';
import '../../../helpers/shared_pref_helper.dart';
import '../models/user.dart';

class UserCubit extends Cubit<User?> {
  UserCubit() : super(null);

  String? _sessionToken;
  double? currentLat;
  double? currentLng;

  void emitUserState(User user) {
    emit(user);
  }

  Future<void> clearUserState() async {
    await deleteUserToken();
    emit(null);
    currentLat = null;
    currentLng = null;
  }

  Future<void> saveUserToken(String token, {bool rememberMe = false}) async {
    _sessionToken = token;

    if (rememberMe) {
      await SharedPrefHelper.setData(SharedPrefKeys.token, token);
    }
  }

  Future<String> getUserToken() async {
    return _sessionToken ?? await SharedPrefHelper.getString(SharedPrefKeys.token);
  }

  Future<void> deleteUserToken() async {
    await SharedPrefHelper.removeData(SharedPrefKeys.token);
    _sessionToken = null;
  }

  Future<void> initUserLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.best),
      );
      currentLat = position.latitude;
      currentLng = position.longitude;
    } catch (e) {
      print("Error getting user location: $e");
    }
  }

  void updateLocation(double lat, double lng) {
    currentLat = lat;
    currentLng = lng;
  }

  Future<String?> getUserId() async {
    try {
      final token = await getUserToken();
      if (token.isEmpty) return null;

      final decodedToken = JwtDecoder.decode(token);

      return decodedToken["id"]?.toString();
    } catch (e) {
      print("Error decoding user id: $e");
      return null;
    }
  }
}
