import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/friends/models/friends_response.dart';
import 'package:restaurant_calorie/core/shared/friends/models/respond_to_friend_request_body.dart';
import 'package:restaurant_calorie/core/shared/friends/repo/friends_repo.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_state.dart';

class AcceptFriendCubit extends Cubit<AcceptFriendState> {
  final FriendsRepo _repo;
  final UserCubit _userCubit;

  AcceptFriendCubit(this._repo, this._userCubit) : super(AcceptFriendState.initial());

  List<User>? requests;

  void getFriendRequests() async {
    if (requests != null) {
      emit(AcceptFriendState.success(requests!));
      return;
    }

    emit(AcceptFriendState.loading());
    final result = await _repo.getFriendRequests();
    result.when(
      success: (data) async {
        final userId = await _userCubit.getUserId();
        requests = data.friendRequests!.map((friendRequest) {
          final otherUser = friendRequest.getOtherUser(userId!);
          return User(
            id: otherUser.id,
            email: otherUser.email,
            fullName: otherUser.fullName,
            requestId: friendRequest.id,
          );
        }).toList();
        emit(AcceptFriendState.success(requests!));
      },
      failure: (error) => emit(AcceptFriendState.error(error.message!)),
    );
  }

  void acceptFriendRequest(String requestId, String userId) async {
    final result = await _repo.acceptFriendRequest(
      RespondToFriendRequestBody(requestId: requestId, status: 'ACCEPTED'),
    );
    result.when(
      success: (data) {
        requests = requests!
            .map((user) => user.id == userId ? user.copyWith(sent: true) : user)
            .toList();
        emit(AcceptFriendState.success(requests!));
      },
      failure: (error) {},
    );
  }
}
