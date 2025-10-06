import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';
import 'package:restaurant_calorie/features/community/data/repo/stories_repo.dart';

import 'my_stories_state.dart';

class MyStoriesCubit extends Cubit<MyStoriesState> {
  final StoriesRepo _repo;
  final UserCubit _userCubit;

  MyStoriesCubit(this._repo, this._userCubit) : super(const MyStoriesState.initial());

  UserStories? stories;

  void getMyStories() async {
    if (stories != null) {
      emit(MyStoriesState.success(stories!));
      return;
    }
    emit(const MyStoriesState.loading());
    final userId = await _userCubit.getUserId();
    final result = await _repo.getStoriesByUser(userId!);
    result.when(
      success: (data) {
        final user = data.stories.first.user;
        final userStories = UserStories(id: 'id', fullName: user!.fullName, stories: data.stories);
        stories = userStories;
        emit(MyStoriesState.success(userStories));
      },
      failure: (error) => emit(MyStoriesState.error(error.message!)),
    );
  }
}
