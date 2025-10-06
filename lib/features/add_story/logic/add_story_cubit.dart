import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/community/data/repo/stories_repo.dart';

import 'add_story_state.dart';

class AddStoryCubit extends Cubit<AddStoryState> {
  final StoriesRepo _repo;
  final UserCubit _userCubit;

  AddStoryCubit(this._repo, this._userCubit) : super(const AddStoryState.initial());

  void setContent(String content) {
    emit(AddStoryState.contentUpdated(content));
  }

  void setImage(File image) {
    emit(AddStoryState.imageSelected(image));
  }

  void createStory({required String content, required File imageFile}) async {
    emit(const AddStoryState.loading());

    final userId = await _userCubit.getUserId();
    try {
      final image = await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.path.split('/').last,
      );
      final result = await _repo.createStory(
        content: content.isEmpty ? '' : content,
        userId: userId!,
        expiresAt: DateTime.now().add(const Duration(days: 1)).toIso8601String(),
        image: image,
      );

      result.when(
        success: (response) => emit(AddStoryState.success(response.data!)),
        failure: (error) => emit(AddStoryState.failure(error.message!)),
      );
    } catch (e) {
      emit(AddStoryState.failure(e.toString()));
    }
  }
}
