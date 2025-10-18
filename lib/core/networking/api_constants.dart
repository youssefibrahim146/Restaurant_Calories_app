import '../helpers/constants.dart';

class ApiConstants {
  static const baseUrl = 'https://restaurant-calories-9n5za.ondigitalocean.app/api/';
  static const socketUrl = 'https://restaurant-calories-9n5za.ondigitalocean.app';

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
  static const nearbyMeals = '$meals/nearby';
  static const filterMeals = '$meals/filters/search';

  /// Profile Endpoints:-
  static const profile = 'profile';

  /// Restaurants Endpoints:-
  static const restaurants = 'res';
  static const restaurantsByType = '$restaurants/type';

  /// Reviews Endpoints:-
  static const review = 'review';
  static const reviewsForRestaurant = '$review/restaurant';

  /// Chat Endpoints:-
  static const chat = 'chat';
  static const messages = 'messages';

  /// Friends Endpoints:-
  static const friends = 'friends';
  static const sendFriendRequest = '$friends/request';
  static const respondToFriendRequest = '$friends/respond';
  static const pendingRequests = '$friends/pending';

  /// Group Endpoints:-
  static const group = 'group';
  static const joinGroup = '$group/join';
  static const sendGroupMessage = '$group/message';

  /// Group Members Endpoints:-
  static const groupMembers = 'groupMem';
  static const groupMembersByGroup = '$groupMembers/group';

  /// Stories Endpoints:-
  static const story = 'story';

  /// Wishlist Endpoints:-
  static const wishlist = 'wishlist';
}
