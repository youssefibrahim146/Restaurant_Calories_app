import '../helpers/constants.dart';

class ApiConstants {
  static const baseUrl = 'http://$ipAddress:3000/api/';

  /// Auth Endpoints:-
  static const auth = 'auth/';
  static const register = '${auth}register';
  static const login = '${auth}login';
  static const forgotPassword = '${auth}forgot-password';
  static const resetPassword = '${auth}reset-password';

  /// Ads Endpoints:-
  static const ads = 'ads/';

  /// TrendyMeals Endpoints:-
  static const trendyMeals = 'trendyMeal/';

  /// Profile Endpoints:-
  static const profile = 'profile/';
}
