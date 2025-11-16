import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';

class LogoutCubit extends Cubit<bool> {
  final UserCubit _userCubit;
  final ProfileCubit _profileCubit;
  final WishlistCubit _wishlistCubit;
  final StoriesCubit _storiesCubit;
  final ConversationsCubit _conversationsCubit;

  LogoutCubit(
    this._userCubit,
    this._profileCubit,
    this._wishlistCubit,
    this._storiesCubit,
    this._conversationsCubit,
  ) : super(false);

  void logout() async {
    await _userCubit.clearUserState();
    await _profileCubit.clearProfileState();
    _storiesCubit.clearStories();
    _wishlistCubit.clearWishlistState();
    _conversationsCubit.clearConversations();
    isLoggedInUser = false;
    emit(true);
    Future.delayed(const Duration(seconds: 5), () {});
    emit(false);
  }
}
