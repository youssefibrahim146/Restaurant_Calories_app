import '../helpers/constants.dart';

class ApiConstants {
  static const baseUrl = 'http://$ipAddress:3000/api/';

  /// Auth Endpoints:-
  static const _auth = 'auth/';
  static const register = '${_auth}register';
  static const login = '${_auth}login';
  static const forgotPassword = '${_auth}forgot-password';
  static const resetPassword = '${_auth}reset-password';

  /// Ads Endpoints:-
  static const ads = 'ads/';

  /// TrendyMeals Endpoints:-
  static const trendyMeals = 'trendyMeal/';
}
