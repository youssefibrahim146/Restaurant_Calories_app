import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/meals/models/meal.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/add_to_wishlist_request.dart';
import 'package:restaurant_calorie/core/shared/wishlist/models/wishlist_item.dart';
import 'package:restaurant_calorie/core/shared/wishlist/repo/wishlist_repo.dart';

import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final WishlistRepo _repo;

  WishlistCubit(this._repo) : super(WishlistState.initial());

  List<WishlistItem>? wishlist;

  void getWishlist() async {
    if (wishlist != null) {
      emit(WishlistState.success(wishlist!));
      return;
    }
    emit(WishlistState.loading());
    final response = await _repo.getWishlist();
    response.when(
      success: (data) {
        wishlist = data.data;
        emit(WishlistState.success(data.data!));
      },
      failure: (error) => emit(WishlistState.error(error.message!)),
    );
  }

  void addMealToWishlist(Meal meal) async {
    emit(WishlistState.loading());
    final tempItem = WishlistItem(
      id: 'temp_${meal.id}',
      userId: '',
      mealId: meal.id,
      createdAt: DateTime.now().toIso8601String(),
      user: User(id: '', fullName: ''),
      meal: meal,
    );

    final previousWishlist = List<WishlistItem>.from(wishlist ?? []);

    wishlist!.add(tempItem);
    emit(WishlistState.success(List<WishlistItem>.from(wishlist!)));

    final response = await _repo.addToWishlist(AddToWishlistRequest(mealId: meal.id));
    response.when(
      success: (data) {
        final realItem = data.data!;
        final index = wishlist!.indexWhere((e) => e.id == tempItem.id);
        if (index != -1) {
          wishlist![index] = realItem;
          emit(WishlistState.success(List.from(wishlist!)));
        }
      },
      failure: (error) {
        wishlist = previousWishlist;
        emit(WishlistState.success(List<WishlistItem>.from(wishlist!)));
      },
    );
  }

  void removeFromWishlist(String id) async {
    emit(WishlistState.loading());
    final previousWishlist = List<WishlistItem>.from(wishlist!);

    wishlist!.removeWhere((element) => element.id == id);
    emit(WishlistState.success(List<WishlistItem>.from(wishlist!)));

    final response = await _repo.removeFromWishlist(id);
    response.when(
      success: (data) {},
      failure: (error) {
        wishlist = previousWishlist;
        emit(WishlistState.success(List<WishlistItem>.from(wishlist!)));
      },
    );
  }

  void clearWishlistState() {
    wishlist = null;
    emit(WishlistState.initial());
  }
}
