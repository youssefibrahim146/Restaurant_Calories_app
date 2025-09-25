import '../helpers/constants.dart';

class ApiConstants {
  static const baseUrl = 'http://$ipAddress:3000/api/';

  /// Auth Endpoints:-
  static const auth = 'auth';
  static const register = '$auth/register';
  static const login = '$auth/login';
  static const forgotPassword = '$auth/forgot-password';
  static const resetPassword = '$auth/reset-password';

  /// Ads Endpoints:-
  static const ads = 'ads';

  /// Meals Endpoints:-
  static const meals = 'meal';
  static const nearbyMeals = 'meal/nearby';

  /// Profile Endpoints:-
  static const profile = 'profile';

  /// Restaurants Endpoints:-
  static const restaurants = 'res';
  static const restaurantsByType = '$restaurants/type';

  /// Reviews Endpoints:-
  static const review = 'review';
  static const reviewsForRestaurant = '$review/restaurant';
}
