import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_state.freezed.dart';

@freezed
abstract class StoryState with _$StoryState {
  const factory StoryState({
    @Default(0.0) double progress,
    @Default(false) bool isPaused,
    @Default(0.0) double dragOffset,
  }) = _StoryState;
}
