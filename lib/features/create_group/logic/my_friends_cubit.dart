import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/friends/models/friends_response.dart';
import 'package:restaurant_calorie/core/shared/friends/repo/friends_repo.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';

import 'my_friends_state.dart';

class MyFriendsCubit extends Cubit<MyFriendsState> {
  final FriendsRepo _repo;
  final UserCubit _userCubit;

  MyFriendsCubit(this._repo, this._userCubit) : super(const MyFriendsState.initial());

  List<User>? friends;

  void getMyFriends() async {
    if (friends != null) {
      emit(MyFriendsState.success(friends!));
      return;
    }
    emit(const MyFriendsState.loading());
    final response = await _repo.getFriends();
    response.when(
      success: (data) async {
        final userId = await _userCubit.getUserId();
        friends = data.friendRequests!
            .map((friendRequest) => friendRequest.getOtherUser(userId!))
            .toList();
        emit(MyFriendsState.success(friends!));
      },
      failure: (error) => emit(MyFriendsState.error(error.message!)),
    );
  }

  Future<void> refreshMyFriends() async {
    emit(const MyFriendsState.loading());
    final response = await _repo.getFriends();
    response.when(
      success: (data) async {
        final userId = await _userCubit.getUserId();
        friends = data.friendRequests!
            .map((friendRequest) => friendRequest.getOtherUser(userId!))
            .toList();
        emit(MyFriendsState.success(friends!));
      },
      failure: (error) => emit(MyFriendsState.error(error.message!)),
    );
  }

  void addFriend(User user) async {
    friends ?? [];
    friends!.add(user);
    emit(MyFriendsState.success(List.from(friends!)));
  }
}
