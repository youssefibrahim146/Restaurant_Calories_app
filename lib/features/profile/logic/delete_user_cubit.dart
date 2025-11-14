import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/features/profile/data/repo/delete_user_repo.dart';

class DeleteUserCubit extends Cubit<bool> {
  final DeleteUserRepo _repo;
  final UserCubit _userCubit;
  final ProfileCubit _profileCubit;
  final WishlistCubit _wishlistCubit;

  DeleteUserCubit(this._repo, this._userCubit, this._profileCubit, this._wishlistCubit)
    : super(false);

  TextEditingController confirmationController = TextEditingController();
  final ValueNotifier<bool> isConfirmed = ValueNotifier(false);

  void init() {
    confirmationController.addListener(() {
      final text = confirmationController.text.trim();
      final matches = text.toLowerCase() == AppStrings.confirm.toLowerCase();
      if (isConfirmed.value != matches) {
        isConfirmed.value = matches;
      }
    });
  }

  void deleteUser() async {
    final userId = await _userCubit.getUserId();
    final result = await _repo.deleteUser(userId!);
    result.when(
      success: (data) {
        _userCubit.clearUserState();
        _profileCubit.clearProfileState();
        _wishlistCubit.clearWishlistState();
        emit(true);
      },
      failure: (error) => emit(false),
    );
  }

  @override
  Future<void> close() {
    confirmationController.dispose();
    isConfirmed.dispose();
    return super.close();
  }
}
