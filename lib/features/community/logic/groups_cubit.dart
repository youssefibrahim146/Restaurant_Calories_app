import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/group/repo/groups_repo.dart';
import 'package:restaurant_calorie/features/community/data/models/get_conversations_response.dart';

import 'groups_state.dart';

class GroupsCubit extends Cubit<GroupsState> {
  final GroupsRepo _repo;

  GroupsCubit(this._repo) : super(const GroupsState.initial());

  List<Conversation>? groups;

  void loadGroups() async {
    if (groups != null) {
      emit(GroupsState.success(groups!));
      return;
    }

    emit(const GroupsState.loading());

    final result = await _repo.getGroups();

    result.when(
      success: (response) async {

        groups = response.groups;
        emit(GroupsState.success(response.groups!));
      },
      failure: (error) {
        emit(GroupsState.error(error.message!));
      },
    );
  }
}
