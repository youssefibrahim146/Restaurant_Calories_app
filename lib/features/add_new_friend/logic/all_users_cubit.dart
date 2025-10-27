import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/friends/models/send_friend_request_body.dart';
import 'package:restaurant_calorie/core/shared/friends/repo/friends_repo.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';
import 'package:restaurant_calorie/core/shared/user/repo/get_all_users_repo.dart';

import 'all_users_state.dart';

class AllUsersCubit extends Cubit<AllUsersState> {
  final GetAllUsersRepo _repo;
  final FriendsRepo _friendsRepo;

  AllUsersCubit(this._repo, this._friendsRepo) : super(const AllUsersState.initial());

  List<User>? users;

  void getAllUsers() async {
    if (users != null) {
      emit(AllUsersState.success(users!));
      return;
    }
    emit(const AllUsersState.loading());
    final response = await _repo.getAllUsers();
    response.when(
      success: (data) {
        users = data.users;
        emit(AllUsersState.success(data.users!));
      },
      failure: (error) => emit(AllUsersState.error(error.message!)),
    );
  }

  void addFriend(String userId) async {
    final response = await _friendsRepo.sendFriendRequest(
      SendFriendRequestBody(addresseeId: userId),
    );
    response.when(
      success: (data) {
        users = users!.map((user) => user.id == userId ? user.copyWith(sent: true) : user).toList();
        emit(AllUsersState.success(users!));
      },
      failure: (error) {},
    );
  }
}
