import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/networking/socket_service.dart';
import 'package:restaurant_calorie/core/shared/group/repo/groups_repo.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

import 'groups_state.dart';

class GroupsCubit extends Cubit<GroupsState> {
  final GroupsRepo _repo;
  final SocketService _socketService;
  final UserCubit _userCubit;

  GroupsCubit(this._repo, this._socketService, this._userCubit)
    : super(const GroupsState.initial());

  List<Conversation>? groups;
  String? _userId;

  void Function(dynamic)? _newGroupMessageHandler;

  void loadGroups() async {
    // if (groups != null) {
    //   emit(GroupsState.success(groups!));
    //   _listenToGroupMessages();
    //   return;
    // }

    emit(const GroupsState.loading());

    final result = await _repo.getGroups();

    result.when(
      success: (response) async {
        _userId ??= await _userCubit.getUserId();
        // groups = response.groups;
        emit(GroupsState.success(response.groups!));
        // _listenToGroupMessages();
      },
      failure: (error) {
        emit(GroupsState.error(error.message!));
      },
    );
  }

  void loadMyGroups() async {
    if (groups != null) {
      emit(GroupsState.success(groups!));
      _listenToGroupMessages();
      return;
    }

    emit(const GroupsState.loading());

    final result = await _repo.getMyGroups();

    result.when(
      success: (response) async {
        _userId ??= await _userCubit.getUserId();
        groups = response.groups;
        emit(GroupsState.success(response.groups!));
        _listenToGroupMessages();
      },
      failure: (error) {
        emit(GroupsState.error(error.message!));
      },
    );
  }

  /// Listen to group messages in real-time
  void _listenToGroupMessages() async {
    if (_userId == null || groups == null) return;
    for (var group in groups!) {
      _socketService.joinConversation(group.id, _userId!);
    }

    _newGroupMessageHandler = (data) {
      final messageData = data['message'];
      final groupId = messageData['groupId'];

      final index = groups!.indexWhere((g) => g.id == groupId);
      if (index != -1) {
        final updatedGroup = groups![index].copyWith(newMessages: true);
        groups![index] = updatedGroup;
        emit(GroupsState.success(List.from(groups!)));
      }
    };

    _socketService.on("newGroupMessage", _newGroupMessageHandler!);

    _socketService.on("groupCreated", (data) async {
      final newGroupData = data['group'];
      if (newGroupData == null) return;

      // Optional: check if this group already exists
      final exists = groups!.any((g) => g.id == newGroupData['id']);
      if (!exists) {
        // Convert to Conversation model
        final newGroup = Conversation(
          id: newGroupData['id'],
          name: newGroupData['name'],
          createdAt: newGroupData['createdAt'],
          members: [],
        );

        // Join the room and add to top of list
        _socketService.joinConversation(newGroup.id, _userId!);
        groups!.insert(0, newGroup);
        emit(GroupsState.success(List.from(groups!)));
      }
    });
  }

  void markGroupsAsRead(String groupId) {
    if (groups == null) return;

    final index = groups!.indexWhere((c) => c.id == groupId);
    if (index != -1) {
      final convo = groups![index];

      if (convo.newMessages == true) {
        final updatedConvo = convo.copyWith(newMessages: false);
        groups![index] = updatedConvo;

        emit(GroupsState.success(List.from(groups!)));
      }
    }
  }

  @override
  Future<void> close() {
    if (_userId != null && groups != null) {
      for (var group in groups!) {
        _socketService.leaveGroup(group.id, _userId!);
      }
    }

    if (_newGroupMessageHandler != null) {
      _socketService.off("newGroupMessage", _newGroupMessageHandler);
      _newGroupMessageHandler = null;
    }

    return super.close();
  }
}
