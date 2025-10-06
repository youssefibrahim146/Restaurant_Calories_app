import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';

class LogoutCubit extends Cubit<bool> {
  final UserCubit _userCubit;
  final ProfileCubit _profileCubit;
  final WishlistCubit _wishlistCubit;

  LogoutCubit(this._userCubit, this._profileCubit, this._wishlistCubit) : super(false);

  void logout() async {
    await _userCubit.clearUserState();
    await _profileCubit.clearProfileState();
    _wishlistCubit.clearWishlistState();
    emit(true);
  }
}
