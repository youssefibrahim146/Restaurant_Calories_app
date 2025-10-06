import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';

part 'my_stories_state.freezed.dart';

@freezed
class MyStoriesState with _$MyStoriesState {
  const factory MyStoriesState.initial() = _Initial;
  const factory MyStoriesState.loading() = _Loading;
  const factory MyStoriesState.success(UserStories data) = _Success;
  const factory MyStoriesState.error(String message) = _Error;
}