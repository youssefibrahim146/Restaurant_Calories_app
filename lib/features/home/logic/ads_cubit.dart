import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/networking/api_result.dart';
import 'package:restaurant_calorie/features/home/data/repo/ads_repo.dart';

import '../data/models/ads_response.dart';
import 'ads_state.dart';

class AdsCubit extends Cubit<AdsState> {
  final AdsRepo _adsRepo;

  AdsCubit(this._adsRepo) : super(const AdsState.initial());

  List<Ad>? _ads;

  void getAds() async {
    if (_ads != null) {
      emit(AdsState.success(_ads!));
      return;
    }

    emit(const AdsState.loading());
    final response = await _adsRepo.getAds();
    response.when(
      success: (data) {
        final now = DateTime.now();
        final filteredAds = data.data!.where((ad) {
          try {
            final endDate = DateTime.parse(ad.endDate);
            return endDate.isAfter(now);
          } catch (_) {
            return false;
          }
        }).toList();

        _ads = filteredAds;
        emit(AdsState.success(filteredAds));
      },
      failure: (error) => emit(AdsState.error(error.message!)),
    );
  }
}
