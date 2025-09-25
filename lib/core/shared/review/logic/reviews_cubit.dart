import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';

class ReviewsCubit extends Cubit<List<Review>> {
  ReviewsCubit() : super([]);

  void loadReviews(List<Review> reviews) {
    emit(reviews);
  }

  void addReview(Review review) {
    final updatedReviews = List<Review>.from(state)..insert(state.length, review);
    emit(updatedReviews);
  }
}
