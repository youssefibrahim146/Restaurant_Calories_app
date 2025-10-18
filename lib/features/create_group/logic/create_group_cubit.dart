import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/group/models/create_group_request.dart';
import 'package:restaurant_calorie/core/shared/group/repo/groups_repo.dart';

import 'create_group_state.dart';

class CreateGroupCubit extends Cubit<CreateGroupState> {
  final GroupsRepo _repo;

  CreateGroupCubit(this._repo) : super(CreateGroupState.initial());

  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();

  void _createGroup() async {
    emit(CreateGroupState.loading());
    final response = await _repo.createGroup(CreateGroupRequest(name: nameController.text.trim()));
    response.when(
      success: (data) => emit(CreateGroupState.success()),
      failure: (error) => emit(CreateGroupState.error(error.message!)),
    );
  }

  void validateThenCreateGroup() {
    if (formKey.currentState!.validate()) {
      _createGroup();
    }
  }
}
