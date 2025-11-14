import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';
import 'package:restaurant_calorie/features/community/data/repo/stories_repo.dart';

import 'stories_state.dart';

class StoriesCubit extends Cubit<StoriesState> {
  final StoriesRepo _repo;
  final UserCubit _userCubit;

  StoriesCubit(this._repo, this._userCubit) : super(StoriesState.initial());

  List<UserStories>? stories;

  void loadStories() async {
    if (stories != null) {
      emit(StoriesState.success(stories!));
      return;
    }
    emit(StoriesState.loading());

    final result = await _repo.getStories();
    List<UserStories> combinedStories = [];
    result.when(
      success: (data) {
        if (data.userStories != null) {
          final stories = data.userStories!.map((e) => e.stories.reversed);
          combinedStories = List.from(stories);
        }
      },
      failure: (error) {
        emit(StoriesState.error(error.message!));
        return;
      },
    );

    final userId = await _userCubit.getUserId();
    if (userId != null) {
      final myStoriesResult = await _repo.getStoriesByUser(userId);
      myStoriesResult.when(
        success: (data) {
          if (data.stories.isNotEmpty) {
            final myUserStories = UserStories(
              id: 'me',
              fullName: AppStrings.me,
              stories: data.stories.reversed.toList(),
            );

            combinedStories.insert(0, myUserStories);
          }
        },
        failure: (_) {},
      );
    }

    stories = combinedStories;
    emit(StoriesState.success(stories!));
  }

  Future<void> refreshStories() async {
    emit(StoriesState.loading());

    final result = await _repo.getStories();
    List<UserStories> combinedStories = [];
    result.when(
      success: (data) {
        if (data.userStories != null) {
          final stories = data.userStories!.map((e) => e.stories.reversed);
          combinedStories = List.from(stories);
        }
      },
      failure: (error) {
        emit(StoriesState.error(error.message!));
        return;
      },
    );

    final userId = await _userCubit.getUserId();
    if (userId != null) {
      final myStoriesResult = await _repo.getStoriesByUser(userId);
      myStoriesResult.when(
        success: (data) {
          if (data.stories.isNotEmpty) {
            final myUserStories = UserStories(
              id: 'me',
              fullName: AppStrings.me,
              stories: data.stories.reversed.toList(),
            );

            combinedStories.insert(0, myUserStories);
          }
        },
        failure: (_) {},
      );
    }

    stories = combinedStories;
    emit(StoriesState.success(stories!));
  }

  void addMyStory(Story newStory) {
    if (stories == null) {
      stories = [
        UserStories(id: 'me', fullName: AppStrings.me, stories: [newStory]),
      ];
    } else {
      final meIndex = stories!.indexWhere((s) => s.id == 'me');
      if (meIndex != -1) {
        stories![meIndex].stories.add(newStory);
      } else {
        stories!.insert(0, UserStories(id: 'me', fullName: AppStrings.me, stories: [newStory]));
      }
    }

    emit(StoriesState.success(stories!));
  }

  void clearStories() async {
    stories = null;
    emit(StoriesState.initial());
  }
}
