import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/features/story/logic/story_state.dart';

class StoryCubit extends Cubit<StoryState> {
  StoryCubit() : super(const StoryState());

  void updateProgress(double value) =>
      emit(state.copyWith(progress: value));

  void pause() => emit(state.copyWith(isPaused: true));

  void resume() => emit(state.copyWith(isPaused: false));

  void updateDrag(double offset) =>
      emit(state.copyWith(dragOffset: offset));

  void resetDrag() => emit(state.copyWith(dragOffset: 0.0));
}