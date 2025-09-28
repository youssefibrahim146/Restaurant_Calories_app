import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';
import 'package:restaurant_calorie/features/community/data/repo/stories_repo.dart';

import 'stories_state.dart';

class StoriesCubit extends Cubit<StoriesState> {
  final StoriesRepo _repo;

  StoriesCubit(this._repo) : super(StoriesState.initial());

  StoriesResponse? stories;

  void loadStories() async {
    if (stories != null) {
      emit(StoriesState.success(stories!));
      return;
    }
    emit(StoriesState.loading());
    final result = await _repo.getStories();
    result.when(
      success: (data) {
        stories = data;
        emit(StoriesState.success(data));
      },
      failure: (error) => emit(StoriesState.error(error.message!)),
    );
  }
}
