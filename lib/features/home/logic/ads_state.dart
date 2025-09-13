import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/ads_response.dart';

part 'ads_state.freezed.dart';

@freezed
class AdsState with _$AdsState {
  const factory AdsState.initial() = _Initial;
  const factory AdsState.loading() = _Loading;
  const factory AdsState.success(List<Ad> ads) = _Success;
  const factory AdsState.error(String message) = _Error;
}