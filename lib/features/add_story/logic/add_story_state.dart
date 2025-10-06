import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_calorie/features/community/data/models/create_story_response.dart';

part 'add_story_state.freezed.dart';

@freezed
class AddStoryState with _$AddStoryState {
  const factory AddStoryState.initial() = _Initial;
  const factory AddStoryState.loading() = _Loading;
  const factory AddStoryState.success(CreateStoryResponseData response) = _Success;
  const factory AddStoryState.failure(String message) = _Failure;
  const factory AddStoryState.imageSelected(File image, {String? content}) = _ImageSelected;
  const factory AddStoryState.contentUpdated(String content, {File? image}) = _ContentUpdated;
}