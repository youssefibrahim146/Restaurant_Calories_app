import 'package:restaurant_calorie/core/shared/review/models/review.dart';

class ReviewsArguments {
  final String restaurantId;
  final List<Review> reviews;

  ReviewsArguments({required this.restaurantId, required this.reviews});
}
